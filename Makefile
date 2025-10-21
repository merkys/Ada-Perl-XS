all: perl/MyAdaModule-0.1.0/blib

ada/libhello.a:
	$(MAKE) -C ada libhello.a

perl/MyAdaModule-0.1.0: ada/libhello.a
	cd perl && dzil build

perl/MyAdaModule-0.1.0/Makefile: perl/MyAdaModule-0.1.0
	cd perl/MyAdaModule-0.1.0 && perl Makefile.PL

perl/MyAdaModule-0.1.0/blib: perl/MyAdaModule-0.1.0/Makefile
	$(MAKE) -C perl/MyAdaModule-0.1.0

clean:
	$(MAKE) -C ada clean
	cd perl && dzil clean
