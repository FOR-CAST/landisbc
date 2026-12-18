test_that("the growth reference readers stop on a row with the wrong number of fields", {
  path <- withr::local_tempfile(fileext = ".csv")
  writeLines(c("series_id,species,bec_group,age,value", "s1,Hw,ICH,10,5", "s1,Hw,ICH,20"), path)
  expect_error(read_tipsy_curves(path), "line 3 has 4")
})

test_that("a ragged row is named by its line in the file, blank lines and quoted breaks included", {
  path <- withr::local_tempfile(fileext = ".csv")
  writeLines(c("series_id,species,bec_group,age,value", "s1,Hw,ICH,10,5", "", "s1,Hw,ICH,20"), path)
  expect_error(read_tipsy_curves(path), "line 4 has 4")
  writeLines(
    c("\"series\nid\",species,bec_group,age,value", "s1,Hw,ICH,10,5", "s1,Hw,ICH,20"),
    path
  )
  expect_error(
    read_tipsy_curves(path),
    "the header has 5 fields, but the row ending on line 4 has 4"
  )
})
