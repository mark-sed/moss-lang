#include <gtest/gtest.h>
#include "ir.hpp"
#include "commons.hpp"
#include "parser.hpp"
#include "source.hpp"
#include "interpreter.hpp"
#include "bytecodegen.hpp"
#include <sstream>
#include <string>

using namespace moss;
using namespace testing;

/** Test to make sure that object and class has access only to its attributes */
TEST(Interpreter, Attributes){
    ustring code = R"(
class M {
    M_VAR = 4

    fun M(a1) {
        this.name = a1
    }

    fun me() {}
}

m = M("smol m")
m.v = true
)";

    SourceFile sf(code, SourceFile::SourceType::STRING);
    Parser parser(sf);

    auto mod = dyn_cast<ir::Module>(parser.parse());

    auto bc = new Bytecode();
    bcgen::BytecodeGen cgen(bc);
    cgen.generate(mod);

    Interpreter *i = new Interpreter(bc, nullptr, true);
    i->run();

    EXPECT_EQ(i->get_exit_code(), 0);

    auto m = i->load_name("m");
    ASSERT_TRUE(m);

    auto M = i->load_name("M");
    ASSERT_TRUE(M);

    ASSERT_TRUE(m->get_attrs());
    ASSERT_TRUE(M->get_attrs());

    // m
    EXPECT_TRUE(m->has_attr("name", i));
    EXPECT_TRUE(m->has_attr("v", i));
    EXPECT_TRUE(m->has_attr("M_VAR", i));
    EXPECT_TRUE(m->has_attr("me", i));
    // Object can see its constructor
    EXPECT_TRUE(m->has_attr("M", i));
    EXPECT_FALSE(m->has_attr("this", i));

    // M
    EXPECT_TRUE(M->has_attr("M_VAR", i));
    EXPECT_TRUE(M->has_attr("me", i));
    EXPECT_TRUE(M->has_attr("M", i));
    EXPECT_FALSE(M->has_attr("name", i));
    EXPECT_FALSE(M->has_attr("v", i));
    EXPECT_FALSE(M->has_attr("a1", i));
    EXPECT_FALSE(M->has_attr("this", i));

    delete i;
    delete bc;
    delete mod;
}

/** Test to make sure that object and class has access only to its attributes */
TEST(Interpreter, ConverterAndGeneratorLists){
    ustring code = R"(
@converter(["m", "m1", "m2"], ["n", "n1", "n2", "n3"])
fun fmn(txt) {}

@converter(["j"], ["k", "k2"])
fun fmn2(txt) {}

@converter("one", ["t1", "t2"])
fun fmn3(txt) {}

@converter(["p1", "p2", "p3"], "z1")
fun fmn3(txt) {}

@generator(["zHTML", "zhtml", "zhtml5"])
fun gen1(txt) {}
)";

    SourceFile sf(code, SourceFile::SourceType::STRING);
    Parser parser(sf);

    auto mod = dyn_cast<ir::Module>(parser.parse());

    auto bc = new Bytecode();
    bcgen::BytecodeGen cgen(bc);
    cgen.generate(mod);

    Interpreter *i = new Interpreter(bc, nullptr, true);
    i->run();

    EXPECT_EQ(i->get_exit_code(), 0);

    for (auto s1: std::vector<ustring>{"m", "m1", "m2"}) {
        for (auto s2: std::vector<ustring>{"n", "n1", "n2", "n3"}) {
            EXPECT_EQ(i->get_converter(s1, s2).size(), 1);
        }
    }

    EXPECT_EQ(i->get_converter("j", "k").size(), 1);
    EXPECT_EQ(i->get_converter("j", "k2").size(), 1);

    EXPECT_EQ(i->get_converter("one", "t1").size(), 1);
    EXPECT_EQ(i->get_converter("one", "t2").size(), 1);

    EXPECT_EQ(i->get_converter("p1", "z1").size(), 1);
    EXPECT_EQ(i->get_converter("p2", "z1").size(), 1);
    EXPECT_EQ(i->get_converter("p3", "z1").size(), 1);

    EXPECT_EQ(i->get_converter("m", "k").size(), 0);

    EXPECT_NE(i->get_generator("zHTML"), nullptr);
    EXPECT_NE(i->get_generator("zhtml"), nullptr);
    EXPECT_NE(i->get_generator("zhtml5"), nullptr);

    delete i;
    delete bc;
    delete mod;
}