#pragma once
inline void *operator new(unsigned long, void *p) {return p;}
