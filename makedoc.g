##  this creates the documentation, needs: GAPDoc and AutoDoc packages, pdflatex
##  
##  Call this with GAP from within the package directory.
##

if fail = LoadPackage("AutoDoc", ">= 2016.01.21") then
    Error("AutoDoc 2016.01.21 or newer is required");
fi;

AutoDoc(rec(
    scaffold := rec(
        includes := [ "chapters.xml" ],
        bib := "bib.xml",
        entities := rec(
            ATLAS := "<Package>Atlas</Package>",
        ),
    ),
    gapdoc := rec( files := ["gap/tmadmin.tmd", "gap/stdgen.gd"] ),
));
