try {
    fun foo() {
        @!unknown_annotation(3)
    }
} catch (x:NameError)
    "caught\n"

try
    @!unknown_module_annotation(35)
catch (e:NameError)
    "caught\n"

try {
    @unknown_class_annotation
    class V {}
} catch (e:NameError)
    "caught\n"

try {
@generator(["HTML", ["html1", "html2"], "html5"])
fun gen2(txt) {}
} catch (e:TypeError)
    "caught\n"

try {
@converter(["md12", "bg"], ["o1", true, "hf"])
fun conv(txt) {}
} catch (e:TypeError)
    "caught\n"