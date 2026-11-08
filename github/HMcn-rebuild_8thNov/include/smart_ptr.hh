#ifndef SMART_PTR_HH
#define SMART_PTR_HH

#include "prelude.h"

// this is just your traditional std::auto_ptr
// (std::auto_ptr was removed from modern standards in favor of std::unique_ptr)

// TODO: make sure this is correct

template <typename T>
struct SmartPtr
{
    typedef T element_type;

    explicit SmartPtr(T * ptr = nullptr)
        : inner(ptr)
    {
    }

#ifdef SMART_PTR_AUTO_PTR_REF
    // SGI auto_ptr_ref conversions (see vendor/libagbc++/memory,
    // __SGI_STL_USE_AUTO_PTR_CONVERSIONS).  A temporary SmartPtr returned by a
    // function is an rvalue and cannot bind to `SmartPtr(SmartPtr &)`, so
    // copy-initialization from it (`SmartPtr<X> y = f();`) has to go through a
    // by-value helper object.  The helper is two words wide -- it records both
    // the source object and the pointer being handed over -- which on this ABI
    // makes it a BLKmode return: the temporary is built in the caller's frame
    // at the hidden return slot.  The constructor below reads the pointer out
    // of the helper first, then releases the source through the recorded
    // owner; that order is what keeps the source's own destructor live.
    //
    // Gated by SMART_PTR_AUTO_PTR_REF: only TUs that define it see this API,
    // so every other translation unit keeps its byte-identical output.
private:
    template <typename U>
    struct auto_ptr_ref
    {
        SmartPtr * owner;
        U * ptr;
        auto_ptr_ref(SmartPtr * o, U * p) : owner(o), ptr(p) {}
    };

public:
    SmartPtr(const auto_ptr_ref<T> & ref)
    {
        T * p = ref.ptr;
        ref.owner->inner = nullptr;
        inner = p;
    }

    template <typename U>
    operator auto_ptr_ref<U>() { return auto_ptr_ref<U>(this, inner); }
#endif // SMART_PTR_AUTO_PTR_REF

    SmartPtr & operator=(T * ptr)
    {
        if (ptr != inner)
            delete inner;
        inner = ptr;
        return *this;
    }

    ~SmartPtr() { delete inner; }

    T & operator*() const { return *inner; }

    T * operator->() const { return inner; }

    T * Get() const { return inner; }

    // TODO
    T * Move()
    {
        T * tmp = inner;
        inner = nullptr;
        return tmp;
    }

private:
    // TODO
    SmartPtr(SmartPtr &) {}

private:
    /* +00 */ T * inner;
};

#endif // SMART_PTR_HH
