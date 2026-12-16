function testprima_ex(test_classical, verbose, nrun)
%TESTPRIMA tests prima extensively on a few VERY simple problems, combining testprima and pdv.
% test_classical is a boolean that controls whether to test the classical version of prima.
% verbose is a boolean that controls whether the solvers print messages.
% nrun is the number of perturbed runs in each call to testprima (default 1500).

if nargin < 3
    nrun = 1500;
end

ver;

root_dir = fileparts(fileparts(pwd()));
cd(root_dir);
options = struct();
options.debug = true;
options.verbose = true;
setup(options);
prima('info')
testprima(false, 1.0e-10, nrun, test_classical, verbose);
setup
setup path
prima('info')
testprima(false, 1.0e-10, nrun, test_classical, verbose);
setup cobyla
setup uobyqa
setup newuoa
setup bobyqa
setup lincoa
setup prima
setup path
setup clean
setup path
setup uninstall
setup path
setup uninstall
cd(fullfile(root_dir, 'matlab', 'tests'));
pdv
cd(root_dir);
setup
prima('info')
cd(fullfile(root_dir, 'matlab', 'examples'));
rosenbrock_example

end
