package tests;

import com.intuit.karate.junit5.Karate;

public class StudentsTest {
    
    static {
        // Isso desativa o aviso de motor que trava o seu log
        System.setProperty("karate.env", "dev");
    }

    @Karate.Test
    Karate testAll() {
        //return Karate.run().tags("~@ignore_mock").relativeTo(getClass());
        return Karate.run("bdd-refactor").relativeTo(getClass());
    }
}