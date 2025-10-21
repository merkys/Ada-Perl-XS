BLIB = perl/MyAdaModule-0.1.0/blib

export PERL5LIB = $(BLIB)/arch:$(BLIB)/lib

all: $(BLIB)

try: $(BLIB)
	perl -lwe 'use MyAdaModule; MyAdaModule::say_hello()'

ada/libhello.a:
	$(MAKE) -C ada libhello.a

perl/MyAdaModule-0.1.0: ada/libhello.a
	cd perl && dzil build

perl/MyAdaModule-0.1.0/Makefile: perl/MyAdaModule-0.1.0
	cd perl/MyAdaModule-0.1.0 && perl Makefile.PL

$(BLIB): perl/MyAdaModule-0.1.0/Makefile
	$(MAKE) -C perl/MyAdaModule-0.1.0

clean:
	$(MAKE) -C ada clean
	cd perl && dzil clean
