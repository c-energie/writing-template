# latexmk runs biber on its own but not makeglossaries: without these rules `make` and
# the review-pdf workflow build a PDF whose list of acronyms is silently empty. Overleaf
# reads this file too, on top of its own rules, which already do the same.
add_cus_dep('acn', 'acr', 0, 'makeglossaries');
add_cus_dep('glo', 'gls', 0, 'makeglossaries');
$clean_ext .= ' acn acr alg glo gls glg ist';

sub makeglossaries {
    my ($base_name, $path) = fileparse($_[0]);
    return system('makeglossaries', '-d', $path, $base_name);
}
