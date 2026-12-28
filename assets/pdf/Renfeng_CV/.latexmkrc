# XeLaTeX for the OpenType fonts; latexmk detects Biber from biblatex's .bcf.
$pdf_mode = 5;
if ($ENV{'CV_BIBER'}) {
    $biber = '"' . $ENV{'CV_BIBER'} . '" %O %S';
}
