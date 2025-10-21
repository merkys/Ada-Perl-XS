#define PERL_NO_GET_CONTEXT
#include "EXTERN.h"
#include "perl.h"
#include "XSUB.h"

extern void adainit();
extern void adafinal();

MODULE = MyAdaModule        PACKAGE = MyAdaModule

void say_hello()
    CODE:
        adainit();
        hello__hello();
        printf("%d\n", hello__add_one(9));
        adafinal();
