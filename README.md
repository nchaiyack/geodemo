# `geodemo` package(s): a pile of accumulated R utilities for geographic and demographic tasks

**The latest version of this package** is `geodemo.v2025.09`. Install it with `pak::pkg_install("rplacd/geodemo/geodemo_v2025_09")`.

**What is this package?**

Over the last two years of my MS at Oregon Health and Science University, I've done a lot of applied epi analyses. In the process, I've accumulated some utilities for working with geographic and demographic data. I recently needed to package it up and document it properly; so I may as well put it on GitHub for posterity.

**What does the latest version (2025-09) contain?**

> Various utilities for geographical and demographic tasks. Currently includes
>
> (a) `ACS.Est`: an S4 class for American Community Survey (ACS) estimates with operations that propagate margins of error, and autovectorize for use in tables, and
>
> (b) `tinygeocorr`: a routine that creates crosswalks for overlapping `sf` geography sets, and calculates data allocation factors by area (population TBD.) The name s of course an homage to MCDC's Geocorr.

**What are these folders for?**

Each folder corresponds to a specific date at which the functionality and functions of this package was frozen. I know this is not usual R practice! This is because I still maintain old code that uses old versions of this package, and therefore have to patch bugs in these old versions.

**How is it licensed?** MIT. A license is distributed along with each version's source tree (in the subfolders.)

**How is this package developed?** I use the `fusen` library, which allows me to turn R notebooks into packages.

I hope this is useful, or at least it doesn't burn your house down.

-- Nick C
