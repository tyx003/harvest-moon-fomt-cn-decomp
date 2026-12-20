#ifndef DSH_VECTOR_H
#define DSH_VECTOR_H

#include <stddef.h>
#include <type_traits.h>
#include <stl_algobase.h>
#include <stl_construct.h>
#include <stl_uninitialized.h>

#ifndef __STL_MAX
#define __STL_MAX(a,b) max((a), (b))
#endif

template<class T> inline void _Construct(T* p, const T& x) { construct(p, x); }
template<class T> inline void _Destroy(T* p) { destroy(p); }
template<class It> inline void _Destroy(It f, It l) { destroy(f, l); }

/* ABI: agbcc ignores always_inline; this toolchain diagnostic is benign. */
static inline __attribute__((always_inline)) unsigned int* fill_n(
    unsigned int* first, unsigned long n, const unsigned int& value)
{
    for (; n > 0; --n, ++first) *first = value;
    return first;
}

template<class I, class F> inline F __uninitialized_copy(I f, I l, F r, __true_type) {
    for (; f != l; ++f, ++r) construct(&*r, *f);
    return r;
}
template<class I, class F> inline F __uninitialized_copy(I f, I l, F r, __false_type) {
    F cur = r;
    for (; f != l; ++f, ++cur) construct(&*cur, *f);
    return cur;
}
template<class F, class N, class T> inline F __uninitialized_fill_n(F f, N n, const T& x, __true_type) {
    for (; n > 0; --n, ++f) construct(&*f, x);
    return f;
}
template<class F, class N, class T> inline F __uninitialized_fill_n(F f, N n, const T& x, __false_type) {
    F cur = f;
    for (; n > 0; --n, ++cur) construct(&*cur, x);
    return cur;
}

template<class T> struct _DshPodType { typedef __false_type type; };
template<> struct _DshPodType<unsigned int> { typedef __true_type type; };
template<> struct _DshPodType<int> { typedef __true_type type; };
template<> struct _DshPodType<unsigned short> { typedef __true_type type; };
template<> struct _DshPodType<short> { typedef __true_type type; };
template<> struct _DshPodType<unsigned char> { typedef __true_type type; };
template<> struct _DshPodType<signed char> { typedef __true_type type; };
template<> struct _DshPodType<unsigned long> { typedef __true_type type; };
template<> struct _DshPodType<long> { typedef __true_type type; };

template<class T, class Alloc>
class vector {
public:
    typedef T value_type;
    typedef T* pointer;
    typedef const T* const_pointer;
    typedef T& reference;
    typedef const T& const_reference;
    typedef Alloc allocator_type;
    typedef unsigned long size_type;
    typedef long difference_type;

    struct _EndStorage {
        Alloc _M_alloc;
        pointer _M_data;
        _EndStorage() : _M_alloc(), _M_data(0) {}
        pointer allocate(size_type n) { return _M_alloc.allocate(n, 0); }
        void deallocate(pointer p, size_type n) { if (p) _M_alloc.deallocate(p, n); }
    };

    pointer _M_start;
    pointer _M_finish;
    _EndStorage _M_end_of_storage;

    vector() : _M_start(0), _M_finish(0), _M_end_of_storage() {}
    ~vector() {
        if (_M_start) {
            _Destroy(_M_start, _M_finish);
            _M_end_of_storage.deallocate(_M_start, size_type(_M_end_of_storage._M_data - _M_start));
        }
    }

    size_type size() const { return size_type(_M_finish - _M_start); }
    bool empty() const { return _M_start == _M_finish; }
    pointer begin() const { return _M_start; }
    pointer end() const { return _M_finish; }

    void _M_set(pointer s, pointer f, pointer e) {
        _M_start = s;
        _M_finish = f;
        _M_end_of_storage._M_data = e;
    }

    void _M_insert_overflow(pointer position, const T& x, __true_type, size_type fill_len, bool atend) {
        const size_type old_size = size();
        const size_type len = old_size + __STL_MAX(old_size, fill_len);
        pointer new_start = _M_end_of_storage.allocate(len);
        pointer new_finish = new_start;
        new_finish = __uninitialized_copy(_M_start, position, new_start, __true_type());
        new_finish = __uninitialized_fill_n(new_finish, fill_len, x, __true_type());
        if (!atend) new_finish = __uninitialized_copy(position, _M_finish, new_finish, __true_type());
        _M_end_of_storage.deallocate(_M_start, size_type(_M_end_of_storage._M_data - _M_start));
        _M_set(new_start, new_finish, new_start + len);
    }
    void _M_insert_overflow(pointer position, const T& x, __false_type, size_type fill_len, bool atend) {
        const size_type old_size = size();
        const size_type len = old_size + __STL_MAX(old_size, fill_len);
        pointer new_start = _M_end_of_storage.allocate(len);
        pointer new_finish = new_start;
        new_finish = __uninitialized_copy(_M_start, position, new_start, __false_type());
        if (fill_len == 1) {
            _Construct(new_finish, x);
            ++new_finish;
        } else {
            new_finish = __uninitialized_fill_n(new_finish, fill_len, x, __false_type());
        }
        if (!atend) new_finish = __uninitialized_copy(position, _M_finish, new_finish, __false_type());
        do { _Destroy(_M_start, _M_finish); } while (0);
        _M_end_of_storage.deallocate(_M_start, size_type(_M_end_of_storage._M_data - _M_start));
        _M_set(new_start, new_finish, new_start + len);
    }

    void _M_insert_aux(pointer position, const T& x) {
        if (_M_finish != _M_end_of_storage._M_data) {
            _Construct(_M_finish, *(_M_finish - 1));
            ++_M_finish;
            pointer p = _M_finish - 2;
            while (p != position) {
                *p = *(p - 1);
                --p;
            }
            *position = x;
        } else {
            _M_insert_overflow(position, x, typename _DshPodType<T>::type(), 1, false);
        }
    }

    void push_back(const T& x) {
        if (_M_finish != _M_end_of_storage._M_data) {
            _Construct(_M_finish, x);
            ++_M_finish;
        } else {
            _M_insert_overflow(_M_finish, x, typename _DshPodType<T>::type(), 1, true);
        }
    }
};

#endif
