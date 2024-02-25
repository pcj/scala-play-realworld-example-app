.PHONY: pin
pin:
	bazelisk run @maven//:pin

.PHONY: gazelle
gazelle:
	bazelisk run gazelle