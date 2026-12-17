# UWIT JupyterHub for Teaching SciPy notebook
Docker image for UWIT JupyterHub for Teaching SciPy Notebook server. 
- Uses Ubuntu linux 24.04 LTS (noble) and Python 3.13.15.
- Detailed information about base SciPy notebook is here: https://jupyter-docker-stacks.readthedocs.io/en/latest/using/selecting.html#jupyter-scipy-notebook
- General information about working with base images is here: https://jupyter-docker-stacks.readthedocs.io/en/latest/index.html
- Installed packages and versions can be viewed in this image's [Dockerfile](Dockerfile) using `pip list` or `conda list`. Dependency trees for both Pip and Conda packages shown below.
- All packages are installed into the default Conda environment, which is active on startup.
- The JupyterLab (v4.6.4) interface is installed and is set as default
- Jupyter Notebook version 7.6.3 installed (accessible at the `/tree` endpoint of the server)

## Running notebook locally
- `docker run -p 8888:8888 us-west1-docker.pkg.dev/uwit-mci-axdd/rttl-images/jupyter-scipy-notebook:2.10`
- Console output will include localhost url with access token.

## Accessing server shell locally
- `docker run -it --entrypoint /bin/bash us-west1-docker.pkg.dev/uwit-mci-axdd/rttl-images/jupyter-scipy-notebook:2.10`

## Installed system packages

- gfortran 13.3.0

## Installed Python packages

### Pip packages
via `pipdeptree --exclude pipdeptree`

```
altair==6.3.0
├── Jinja2 [required: Any, installed: 3.1.6]
│   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
├── jsonschema [required: >=3.0, installed: 4.26.0]
│   ├── attrs [required: >=22.2.0, installed: 26.1.0]
│   ├── jsonschema-specifications [required: >=2023.3.6, installed: 2025.9.1]
│   │   └── referencing [required: >=0.31.0, installed: 0.37.0]
│   │       ├── attrs [required: >=22.2.0, installed: 26.1.0]
│   │       └── rpds-py [required: >=0.7.0, installed: 2026.6.3]
│   ├── referencing [required: >=0.28.4, installed: 0.37.0] (*)
│   └── rpds-py [required: >=0.25.0, installed: 2026.6.3]
├── narwhals [required: >=2.4.0, installed: 2.26.0]
├── packaging [required: Any, installed: 26.4]
└── typing_extensions [required: >=4.12.0, installed: 4.16.0]
astroalign==2.6.2
├── numpy [required: Any, installed: 2.5.3]
├── scikit-image [required: Any, installed: 0.26.0]
│   ├── ImageIO [required: >=2.33,!=2.35.0, installed: 2.37.4]
│   │   ├── numpy [required: Any, installed: 2.5.3]
│   │   └── pillow [required: >=8.3.2, installed: 12.3.0]
│   ├── lazy-loader [required: >=0.4, installed: 0.6]
│   │   └── packaging [required: Any, installed: 26.4]
│   ├── networkx [required: >=3.0, installed: 3.7]
│   ├── numpy [required: >=1.24, installed: 2.5.3]
│   ├── packaging [required: >=21, installed: 26.4]
│   ├── pillow [required: >=10.1, installed: 12.3.0]
│   ├── scipy [required: >=1.11.4, installed: 1.18.1]
│   │   └── numpy [required: >=2.0.0,<2.8, installed: 2.5.3]
│   └── tifffile [required: >=2022.8.12, installed: 2026.9.20]
│       └── numpy [required: >=2.1, installed: 2.5.3]
├── scipy [required: Any, installed: 1.18.1] (*)
└── sep [required: >=1.4.0, installed: 1.4.1]
    └── numpy [required: >=1.26.4, installed: 2.5.3]
astroML==1.0.2.post1
├── astropy [required: >=3.0, installed: 8.0.3]
│   ├── astropy-iers-data [required: >=0.2026.10.19.0.52.1, installed: 0.2026.12.14.0.39.43]
│   ├── numpy [required: >=2.0, installed: 2.5.3]
│   ├── packaging [required: >=25.0, installed: 26.4]
│   ├── pyerfa [required: >=2.0.1.3, installed: 2.0.1.5]
│   │   └── numpy [required: >=1.19.3, installed: 2.5.3]
│   └── PyYAML [required: >=6.0.0, installed: 6.0.3]
├── matplotlib [required: >=3.0, installed: 3.10.9]
│   ├── contourpy [required: >=1.0.1, installed: 1.4.0]
│   │   └── numpy [required: >=2.0, installed: 2.5.3]
│   ├── cycler [required: >=0.10, installed: 0.12.1]
│   ├── fonttools [required: >=4.22.0, installed: 4.66.0]
│   ├── kiwisolver [required: >=1.3.1, installed: 1.5.1]
│   ├── numpy [required: >=1.23, installed: 2.5.3]
│   ├── packaging [required: >=20.0, installed: 26.4]
│   ├── pillow [required: >=8, installed: 12.3.0]
│   ├── pyparsing [required: >=3, installed: 3.3.3]
│   └── python-dateutil [required: >=2.7, installed: 2.9.0.post0]
│       └── six [required: >=1.5, installed: 1.17.0]
├── numpy [required: >=1.13, installed: 2.5.3]
├── scikit-learn [required: >=0.18, installed: 1.9.1]
│   ├── joblib [required: >=1.4.0, installed: 1.6.0]
│   │   └── cloudpickle [required: >=3.0, installed: 3.1.2]
│   ├── narwhals [required: >=2.0.1, installed: 2.26.0]
│   ├── numpy [required: >=1.24.1, installed: 2.5.3]
│   ├── scipy [required: >=1.10.0, installed: 1.18.1]
│   │   └── numpy [required: >=2.0.0,<2.8, installed: 2.5.3]
│   └── threadpoolctl [required: >=3.5.0, installed: 3.7.0]
└── scipy [required: >=0.18, installed: 1.18.1] (*)
astroplan==0.10.1
├── astropy [required: >=4, installed: 8.0.3]
│   ├── astropy-iers-data [required: >=0.2026.10.19.0.52.1, installed: 0.2026.12.14.0.39.43]
│   ├── numpy [required: >=2.0, installed: 2.5.3]
│   ├── packaging [required: >=25.0, installed: 26.4]
│   ├── pyerfa [required: >=2.0.1.3, installed: 2.0.1.5]
│   │   └── numpy [required: >=1.19.3, installed: 2.5.3]
│   └── PyYAML [required: >=6.0.0, installed: 6.0.3]
├── numpy [required: >=1.17, installed: 2.5.3]
├── pytz [required: Any, installed: 2026.6]
└── six [required: Any, installed: 1.17.0]
astroquery==0.4.12
├── astropy [required: >=5.0, installed: 8.0.3]
│   ├── astropy-iers-data [required: >=0.2026.10.19.0.52.1, installed: 0.2026.12.14.0.39.43]
│   ├── numpy [required: >=2.0, installed: 2.5.3]
│   ├── packaging [required: >=25.0, installed: 26.4]
│   ├── pyerfa [required: >=2.0.1.3, installed: 2.0.1.5]
│   │   └── numpy [required: >=1.19.3, installed: 2.5.3]
│   └── PyYAML [required: >=6.0.0, installed: 6.0.3]
├── beautifulsoup4 [required: >=4.10, installed: 4.15.0]
│   ├── soupsieve [required: >=1.6.1, installed: 2.10]
│   └── typing_extensions [required: >=4.0.0, installed: 4.16.0]
├── html5lib [required: >=0.999, installed: 1.1]
│   ├── six [required: >=1.9, installed: 1.17.0]
│   └── webencodings [required: Any, installed: 0.5.1]
├── keyring [required: >=23.0, installed: 25.7.0]
│   ├── jaraco.classes [required: Any, installed: 3.4.0]
│   │   └── more-itertools [required: Any, installed: 11.2.1]
│   ├── jaraco.context [required: Any, installed: 6.1.2]
│   ├── jaraco.functools [required: Any, installed: 4.6.0]
│   │   └── more-itertools [required: Any, installed: 11.2.1]
│   ├── jeepney [required: >=0.4.2, installed: 0.9.0]
│   └── SecretStorage [required: >=3.2, installed: 3.5.0]
│       ├── cryptography [required: >=2.0, installed: 50.0.1]
│       │   └── cffi [required: >=2.0.0, installed: 2.1.1]
│       │       └── pycparser [required: Any, installed: 3.0]
│       └── jeepney [required: >=0.6, installed: 0.9.0]
├── numpy [required: >=1.22, installed: 2.5.3]
├── pyvo [required: >=1.5, installed: 1.10.0]
│   ├── astropy [required: >=5.0, installed: 8.0.3] (*)
│   └── requests [required: Any, installed: 2.34.2]
│       ├── certifi [required: >=2023.5.7, installed: 2026.7.22]
│       ├── charset-normalizer [required: >=2,<4, installed: 3.5.1]
│       ├── idna [required: >=2.5,<4, installed: 3.20]
│       └── urllib3 [required: >=1.26,<3, installed: 2.8.0]
└── requests [required: >=2.26, installed: 2.34.2] (*)
backports.tarfile==1.2.0
biogeme==3.3.5
├── biogeme-optimization [required: >=0.0.11,<0.1, installed: 0.0.14]
│   ├── dominate [required: >=2.9.1, installed: 3.1.0]
│   ├── icecream [required: >=2.1.3, installed: 2.3.1]
│   │   ├── asttokens [required: >=2.0.1, installed: 3.0.2]
│   │   ├── colorama [required: >=0.3.9, installed: 0.4.6]
│   │   ├── executing [required: >=2.1.0, installed: 2.2.1]
│   │   └── Pygments [required: >=2.2.0, installed: 2.21.0]
│   ├── lark [required: >=1.2.2, installed: 1.3.1]
│   ├── matplotlib [required: >=3.9.4,<4, installed: 3.10.9]
│   │   ├── contourpy [required: >=1.0.1, installed: 1.4.0]
│   │   │   └── numpy [required: >=2.0, installed: 2.5.3]
│   │   ├── cycler [required: >=0.10, installed: 0.12.1]
│   │   ├── fonttools [required: >=4.22.0, installed: 4.66.0]
│   │   ├── kiwisolver [required: >=1.3.1, installed: 1.5.1]
│   │   ├── numpy [required: >=1.23, installed: 2.5.3]
│   │   ├── packaging [required: >=20.0, installed: 26.4]
│   │   ├── pillow [required: >=8, installed: 12.3.0]
│   │   ├── pyparsing [required: >=3, installed: 3.3.3]
│   │   └── python-dateutil [required: >=2.7, installed: 2.9.0.post0]
│   │       └── six [required: >=1.5, installed: 1.17.0]
│   ├── networkx [required: >=3.4, installed: 3.7]
│   ├── numpy [required: >=2.0.2,<3, installed: 2.5.3]
│   ├── scipy [required: >=1.13.1,<2, installed: 1.18.1]
│   │   └── numpy [required: >=2.0.0,<2.8, installed: 2.5.3]
│   ├── tabulate [required: >=0.9.0, installed: 0.10.0]
│   └── tomlkit [required: >=0.13.2,<1, installed: 0.15.3]
├── fuzzywuzzy [required: >=0.18.0, installed: 0.18.0]
├── h5netcdf [required: >=1.8.1, installed: 1.9.0]
│   ├── numpy [required: Any, installed: 2.5.3]
│   └── packaging [required: Any, installed: 26.4]
├── h5py [required: >=3.16.0, installed: 3.16.0]
│   └── numpy [required: >=1.21.2, installed: 2.5.3]
├── ipython [required: >=9.14.1, installed: 9.17.1]
│   ├── ipython_pygments_lexers [required: >=1.0.0, installed: 1.1.1]
│   │   └── Pygments [required: Any, installed: 2.21.0]
│   ├── jedi [required: >=0.18.2, installed: 0.20.0]
│   │   └── parso [required: >=0.8.6,<0.9.0, installed: 0.8.7]
│   ├── matplotlib-inline [required: >=0.1.6, installed: 0.2.2]
│   │   └── traitlets [required: Any, installed: 5.16.1]
│   ├── pexpect [required: >4.6, installed: 4.9.0]
│   │   └── ptyprocess [required: >=0.5, installed: 0.7.0]
│   ├── prompt_toolkit [required: >=3.0.41,<3.1.0, installed: 3.0.53]
│   │   └── wcwidth [required: >=0.1.4, installed: 0.9.1]
│   ├── psutil [required: >=7, installed: 7.2.2]
│   ├── Pygments [required: >=2.14.0, installed: 2.21.0]
│   ├── stack_data [required: >=0.6.0, installed: 0.6.3]
│   │   ├── asttokens [required: >=2.1.0, installed: 3.0.2]
│   │   ├── executing [required: >=1.2.0, installed: 2.2.1]
│   │   └── pure_eval [required: Any, installed: 0.2.4]
│   └── traitlets [required: >=5.13.0, installed: 5.16.1]
├── jax [required: >=0.10.1, installed: 0.12.1]
│   ├── jaxlib [required: <=0.12.1,>=0.12.1, installed: 0.12.1]
│   │   ├── ml_dtypes [required: >=0.5.0, installed: 0.7.0]
│   │   │   ├── numpy [required: >=2.0.0, installed: 2.5.3]
│   │   │   └── numpy [required: >=2.1.0, installed: 2.5.3]
│   │   ├── numpy [required: >=2.0, installed: 2.5.3]
│   │   └── scipy [required: >=1.14, installed: 1.18.1] (*)
│   ├── ml_dtypes [required: >=0.5.0, installed: 0.7.0] (*)
│   ├── numpy [required: >=2.2, installed: 2.5.3]
│   ├── opt_einsum [required: Any, installed: 3.4.0]
│   └── scipy [required: >=1.15, installed: 1.18.1] (*)
├── Jinja2 [required: >=3.1.6, installed: 3.1.6]
│   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
├── joblib [required: >=1.5.3, installed: 1.6.0]
│   └── cloudpickle [required: >=3.0, installed: 3.1.2]
├── matplotlib [required: >=3.10.9,<4, installed: 3.10.9] (*)
├── numpy [required: >=2.4.6,<3, installed: 2.5.3]
├── numpyro [required: >=0.21.0, installed: 0.22.0]
│   ├── jax [required: >=0.7.0, installed: 0.12.1] (*)
│   ├── jaxlib [required: >=0.7.0, installed: 0.12.1] (*)
│   ├── multipledispatch [required: Any, installed: 1.0.0]
│   ├── numpy [required: Any, installed: 2.5.3]
│   └── tqdm [required: Any, installed: 4.70.1]
├── pandas [required: >=2.3.3,<3, installed: 2.3.3]
│   ├── numpy [required: >=1.26.0, installed: 2.5.3]
│   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0] (*)
│   ├── pytz [required: >=2020.1, installed: 2026.6]
│   └── tzdata [required: >=2022.7, installed: 2026.4]
├── pymc [required: >=6.0.1, installed: 6.5.0]
│   ├── arviz [required: >=1.1.0,<2.0, installed: 1.3.0]
│   │   ├── arviz-base [required: >=1.3.0,<1.4.0, installed: 1.3.1]
│   │   │   ├── lazy-loader [required: >=0.4, installed: 0.6]
│   │   │   │   └── packaging [required: Any, installed: 26.4]
│   │   │   ├── numpy [required: >=2, installed: 2.5.3]
│   │   │   ├── typing_extensions [required: >=3.10, installed: 4.16.0]
│   │   │   └── xarray [required: >=2024.11.0, installed: 2026.12.0]
│   │   │       ├── numpy [required: >=2.2, installed: 2.5.3]
│   │   │       ├── packaging [required: >=25.0, installed: 26.4]
│   │   │       └── pandas [required: >=2.3, installed: 2.3.3] (*)
│   │   ├── arviz-plots [required: >=1.3.0,<1.4.0, installed: 1.3.2]
│   │   │   ├── arviz-base [required: >=1.3.1,<1.4.0, installed: 1.3.1] (*)
│   │   │   └── arviz-stats [required: >=1.3.3,<1.4.0, installed: 1.3.3]
│   │   │       ├── arviz-base [required: >=1.3.1,<1.4.0, installed: 1.3.1, extra: xarray] (*)
│   │   │       ├── numpy [required: >=2, installed: 2.5.3]
│   │   │       ├── scipy [required: >=1.13, installed: 1.18.1] (*)
│   │   │       ├── xarray [required: >=2024.11.0, installed: 2026.12.0, extra: xarray] (*)
│   │   │       └── xarray-einstats [required: Any, installed: 0.11.0, extra: xarray]
│   │   │           ├── numpy [required: >=2.0, installed: 2.5.3]
│   │   │           ├── scipy [required: >=1.14, installed: 1.18.1] (*)
│   │   │           └── xarray [required: >=2024.7.0, installed: 2026.12.0] (*)
│   │   └── arviz-stats [required: >=1.3.0,<1.4.0, installed: 1.3.3] (*)
│   ├── better_optimize [required: >=0.5.1,<0.6, installed: 0.5.1]
│   │   ├── joblib [required: >=1.4, installed: 1.6.0] (*)
│   │   ├── numpy [required: Any, installed: 2.5.3]
│   │   ├── pandas [required: Any, installed: 2.3.3] (*)
│   │   ├── rich [required: Any, installed: 15.0.0]
│   │   │   ├── markdown-it-py [required: >=2.2.0, installed: 4.3.0]
│   │   │   │   └── mdurl [required: ~=0.1, installed: 0.1.2]
│   │   │   └── Pygments [required: >=2.13.0,<3.0.0, installed: 2.21.0]
│   │   ├── scipy [required: >=1.18, installed: 1.18.1] (*)
│   │   └── threadpoolctl [required: Any, installed: 3.7.0]
│   ├── cachetools [required: >=4.2.1,<8, installed: 7.3.6]
│   ├── cloudpickle [required: Any, installed: 3.1.2]
│   ├── numpy [required: >=1.25.0, installed: 2.5.3]
│   ├── pandas [required: >=0.24.0, installed: 2.3.3] (*)
│   ├── pytensor [required: >=3.4,<3.5, installed: 3.4.1]
│   │   ├── filelock [required: >=3.15, installed: 4.6.1]
│   │   ├── numba [required: >=0.58,<=0.68.1, installed: 0.67.0]
│   │   │   ├── llvmlite [required: >=0.49.0.dev0,<0.50, installed: 0.49.0]
│   │   │   └── numpy [required: >=1.22,<2.6, installed: 2.5.3]
│   │   ├── numpy [required: >=2.0, installed: 2.5.3]
│   │   ├── scipy [required: >=1,<2, installed: 1.18.1] (*)
│   │   └── setuptools [required: >=59.0.0, installed: 84.0.0]
│   ├── rich [required: >=13.7.1, installed: 15.0.0] (*)
│   ├── scipy [required: >=1.4.1, installed: 1.18.1] (*)
│   ├── threadpoolctl [required: >=3.1.0,<4.0.0, installed: 3.7.0]
│   └── typing_extensions [required: >=3.7.4, installed: 4.16.0]
├── python-Levenshtein [required: >=0.27.3, installed: 0.27.4]
│   └── Levenshtein [required: ==0.27.4, installed: 0.27.4]
│       └── RapidFuzz [required: >=3.9.0,<4.0.0, installed: 3.14.7]
├── PyYAML [required: >=6.0.3, installed: 6.0.3]
├── scipy [required: >=1.17.1,<2, installed: 1.18.1] (*)
├── tabulate [required: >=0.10.0, installed: 0.10.0]
├── tomlkit [required: >=0.15.0, installed: 0.15.3]
├── tqdm [required: >=4.68.1, installed: 4.70.1]
└── tqdm_joblib [required: >=0.0.5, installed: 0.0.5]
    └── tqdm [required: Any, installed: 4.70.1]
bokeh==3.10.0
├── Jinja2 [required: >=2.9, installed: 3.1.6]
│   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
├── narwhals [required: >=1.13, installed: 2.26.0]
├── numpy [required: >=1.16, installed: 2.5.3]
├── packaging [required: >=16.8, installed: 26.4]
├── pillow [required: >=7.1.0, installed: 12.3.0]
├── PyYAML [required: >=3.10, installed: 6.0.3]
├── tornado [required: >=6.2, installed: 6.5.10]
└── xyzservices [required: >=2021.9.1, installed: 2026.9.1]
Bottleneck==1.6.0
└── numpy [required: Any, installed: 2.5.3]
Brotli==1.2.0
cached-property==2.0.1
ccdproc==2.5.1
├── astropy [required: >=5.0.1, installed: 8.0.3]
│   ├── astropy-iers-data [required: >=0.2026.10.19.0.52.1, installed: 0.2026.12.14.0.39.43]
│   ├── numpy [required: >=2.0, installed: 2.5.3]
│   ├── packaging [required: >=25.0, installed: 26.4]
│   ├── pyerfa [required: >=2.0.1.3, installed: 2.0.1.5]
│   │   └── numpy [required: >=1.19.3, installed: 2.5.3]
│   └── PyYAML [required: >=6.0.0, installed: 6.0.3]
├── astroscrappy [required: >=1.1.0, installed: 1.2.0]
│   ├── astropy [required: Any, installed: 8.0.3] (*)
│   └── numpy [required: Any, installed: 2.5.3]
├── numpy [required: >=1.24, installed: 2.5.3]
├── reproject [required: >=0.7, installed: 0.21.0]
│   ├── astropy [required: >=5.0, installed: 8.0.3] (*)
│   ├── astropy_healpix [required: >=1.0, installed: 2.0.1]
│   │   ├── astropy [required: >=6.1, installed: 8.0.3] (*)
│   │   └── numpy [required: >=2, installed: 2.5.3]
│   ├── dask [required: >=2024.4.1, installed: 2026.8.0]
│   │   ├── click [required: >=8.1, installed: 8.5.0]
│   │   ├── cloudpickle [required: >=3.0.0, installed: 3.1.2]
│   │   ├── fsspec [required: >=2021.9.0, installed: 2026.9.0]
│   │   ├── numpy [required: >=1.24, installed: 2.5.3, extra: array]
│   │   ├── packaging [required: >=20.0, installed: 26.4]
│   │   ├── partd [required: >=1.4.0, installed: 1.4.2]
│   │   │   ├── locket [required: Any, installed: 1.0.0]
│   │   │   └── toolz [required: Any, installed: 1.1.0]
│   │   ├── PyYAML [required: >=5.4.1, installed: 6.0.3]
│   │   └── toolz [required: >=0.12.0, installed: 1.1.0]
│   ├── dask-image [required: >=2025.11.0, installed: 2026.5.0]
│   │   ├── dask [required: >=2024.4.1, installed: 2026.8.0] (*)
│   │   ├── numpy [required: >=1.18, installed: 2.5.3]
│   │   ├── PIMS [required: >=0.4.1, installed: 0.7]
│   │   │   ├── ImageIO [required: Any, installed: 2.37.4]
│   │   │   │   ├── numpy [required: Any, installed: 2.5.3]
│   │   │   │   └── pillow [required: >=8.3.2, installed: 12.3.0]
│   │   │   ├── numpy [required: >=1.19, installed: 2.5.3]
│   │   │   ├── packaging [required: Any, installed: 26.4]
│   │   │   ├── slicerator [required: >=0.9.8, installed: 1.1.0]
│   │   │   └── tifffile [required: Any, installed: 2026.9.20]
│   │   │       └── numpy [required: >=2.1, installed: 2.5.3]
│   │   ├── scipy [required: >=1.7.0, installed: 1.18.1]
│   │   │   └── numpy [required: >=2.0.0,<2.8, installed: 2.5.3]
│   │   └── tifffile [required: >=2020.10.1, installed: 2026.9.20] (*)
│   ├── fsspec [required: >=2021.9, installed: 2026.9.0]
│   ├── numpy [required: >=1.23, installed: 2.5.3]
│   ├── pillow [required: >=10.0, installed: 12.3.0]
│   ├── PyAVM [required: >=0.9.6, installed: 0.9.10]
│   ├── scipy [required: >=1.9, installed: 1.18.1] (*)
│   └── zarr [required: >=2.17.0, installed: 3.4.2]
│       ├── donfig [required: >=0.8, installed: 0.8.1.post1]
│       │   └── PyYAML [required: Any, installed: 6.0.3]
│       ├── google-crc32c [required: >=1.5, installed: 1.9.1]
│       ├── msgspec [required: >=0.19, installed: 0.22.0]
│       ├── numcodecs [required: >=0.16.6,!=0.17.0, installed: 0.17.1]
│       │   ├── numpy [required: >=2.0, installed: 2.5.3]
│       │   └── typing_extensions [required: Any, installed: 4.16.0]
│       ├── numpy [required: >=2, installed: 2.5.3]
│       ├── packaging [required: >=22.0, installed: 26.4]
│       └── typing_extensions [required: >=4.14, installed: 4.16.0]
├── scikit-image [required: Any, installed: 0.26.0]
│   ├── ImageIO [required: >=2.33,!=2.35.0, installed: 2.37.4] (*)
│   ├── lazy-loader [required: >=0.4, installed: 0.6]
│   │   └── packaging [required: Any, installed: 26.4]
│   ├── networkx [required: >=3.0, installed: 3.7]
│   ├── numpy [required: >=1.24, installed: 2.5.3]
│   ├── packaging [required: >=21, installed: 26.4]
│   ├── pillow [required: >=10.1, installed: 12.3.0]
│   ├── scipy [required: >=1.11.4, installed: 1.18.1] (*)
│   └── tifffile [required: >=2022.8.12, installed: 2026.9.20] (*)
└── scipy [required: Any, installed: 1.18.1] (*)
choicemodels==0.3
├── numpy [required: >=1.21, installed: 2.5.3]
├── pandas [required: >=1.5,<4, installed: 2.3.3]
│   ├── numpy [required: >=1.26.0, installed: 2.5.3]
│   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0]
│   │   └── six [required: >=1.5, installed: 1.17.0]
│   ├── pytz [required: >=2020.1, installed: 2026.6]
│   └── tzdata [required: >=2022.7, installed: 2026.4]
├── patsy [required: >=0.5, installed: 1.0.3]
│   ├── numpy [required: >=1.4, installed: 2.5.3]
│   └── packaging [required: Any, installed: 26.4]
├── scipy [required: >=1.7, installed: 1.18.1]
│   └── numpy [required: >=2.0.0,<2.8, installed: 2.5.3]
├── statsmodels [required: >=0.13, installed: 0.15.0]
│   ├── formulaic [required: >=1.1.0, installed: 1.2.2]
│   │   ├── interface_meta [required: >=1.2.0, installed: 1.3.0]
│   │   ├── narwhals [required: >=1.17, installed: 2.26.0]
│   │   ├── numpy [required: >=1.20.0, installed: 2.5.3]
│   │   ├── pandas [required: >=1.3, installed: 2.3.3] (*)
│   │   ├── scipy [required: >=1.6, installed: 1.18.1] (*)
│   │   ├── typing_extensions [required: >=4.2.0, installed: 4.16.0]
│   │   └── wrapt [required: >=1.17.0rc1, installed: 2.5.0]
│   ├── numpy [required: >=1.23.5,<3, installed: 2.5.3]
│   ├── packaging [required: >=21.3, installed: 26.4]
│   ├── pandas [required: >=1.4,!=2.1.0, installed: 2.3.3] (*)
│   ├── patsy [required: >=0.5.6, installed: 1.0.3] (*)
│   └── scipy [required: >=1.8,!=1.9.2, installed: 1.18.1] (*)
└── tqdm [required: >=4.64, installed: 4.70.1]
conda-libmamba-solver==26.7.0
├── boltons [required: >=23.0.0, installed: 26.2.0]
└── conda [required: >=26.5, installed: 26.7.2]
    ├── archspec [required: >=0.2.3, installed: 0.2.5]
    ├── backports.zstd [required: >=1.3.0, installed: 1.7.0]
    ├── boltons [required: >=23.0.0, installed: 26.2.0]
    ├── charset-normalizer [required: Any, installed: 3.5.1]
    ├── conda-package-handling [required: >=2.2.0, installed: 2.6.0]
    │   ├── backports.zstd [required: >=1.1.0, installed: 1.7.0]
    │   ├── conda_package_streaming [required: >=0.13.0, installed: 0.13.0]
    │   │   ├── backports.zstd [required: Any, installed: 1.7.0]
    │   │   └── requests [required: Any, installed: 2.34.2]
    │   │       ├── certifi [required: >=2023.5.7, installed: 2026.7.22]
    │   │       ├── charset-normalizer [required: >=2,<4, installed: 3.5.1]
    │   │       ├── idna [required: >=2.5,<4, installed: 3.20]
    │   │       └── urllib3 [required: >=1.26,<3, installed: 2.8.0]
    │   └── requests [required: Any, installed: 2.34.2] (*)
    ├── distro [required: >=1.5.0, installed: 1.9.0]
    ├── frozendict [required: >=2.4.2, installed: 2.4.7]
    ├── menuinst [required: >=2, installed: 2.5.2]
    │   └── tomli_w [required: Any, installed: 1.2.0]
    ├── msgpack [required: >=1.1.1, installed: 1.2.2]
    ├── packaging [required: >=23.0, installed: 26.4]
    ├── platformdirs [required: >=3.10.0, installed: 4.12.0]
    ├── pluggy [required: >=1.6.0, installed: 1.6.0]
    ├── pycosat [required: >=0.6.3, installed: 0.6.6]
    ├── requests [required: >=2.28.0,<3, installed: 2.34.2] (*)
    ├── ruamel.yaml [required: >=0.11.14,<0.20, installed: 0.19.1]
    ├── setuptools [required: >=60.0.0, installed: 84.0.0]
    ├── tqdm [required: >=4, installed: 4.70.1]
    └── truststore [required: >=0.8.0, installed: 0.10.4]
conda-lockfiles==0.2.2
├── pydantic [required: >=2.12.5,<3, installed: 2.13.5]
│   ├── annotated-types [required: >=0.6.0, installed: 0.8.0]
│   ├── pydantic_core [required: ==2.46.5, installed: 2.46.5]
│   │   └── typing_extensions [required: >=4.14.1, installed: 4.16.0]
│   ├── typing_extensions [required: >=4.14.1, installed: 4.16.0]
│   └── typing-inspection [required: >=0.4.2, installed: 0.4.4]
│       └── typing_extensions [required: >=4.15.0, installed: 4.16.0]
└── ruamel.yaml [required: Any, installed: 0.19.1]
conda-pypi==0.12.0
├── build [required: Any, installed: 1.6.1]
│   ├── packaging [required: >=24.0, installed: 26.4]
│   └── pyproject_hooks [required: Any, installed: 1.2.0]
├── conda_index [required: >=0.12.0, installed: 0.13.0]
│   ├── backports.zstd [required: >=1.3.0, installed: 1.7.0]
│   ├── conda_package_streaming [required: >=0.12.0, installed: 0.13.0]
│   │   ├── backports.zstd [required: Any, installed: 1.7.0]
│   │   └── requests [required: Any, installed: 2.34.2]
│   │       ├── certifi [required: >=2023.5.7, installed: 2026.7.22]
│   │       ├── charset-normalizer [required: >=2,<4, installed: 3.5.1]
│   │       ├── idna [required: >=2.5,<4, installed: 3.20]
│   │       └── urllib3 [required: >=1.26,<3, installed: 2.8.0]
│   ├── Jinja2 [required: Any, installed: 3.1.6]
│   │   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
│   ├── msgpack [required: >=1.1.1, installed: 1.2.2]
│   └── ruamel.yaml [required: Any, installed: 0.19.1]
├── conda_package_streaming [required: >=0.11, installed: 0.13.0] (*)
├── installer [required: >=1.0, installed: 1.1.0]
├── packaging [required: Any, installed: 26.4]
├── platformdirs [required: Any, installed: 4.12.0]
└── unearth [required: Any, installed: 0.18.3]
    ├── httpx [required: >=0.27.0,<1, installed: 0.28.1]
    │   ├── anyio [required: Any, installed: 4.15.1]
    │   │   ├── idna [required: >=2.8, installed: 3.20]
    │   │   └── typing_extensions [required: >=4.16.0, installed: 4.16.0]
    │   ├── certifi [required: Any, installed: 2026.7.22]
    │   ├── httpcore [required: ==1.*, installed: 1.0.9]
    │   │   ├── certifi [required: Any, installed: 2026.7.22]
    │   │   └── h11 [required: >=0.16, installed: 0.16.0]
    │   └── idna [required: Any, installed: 3.20]
    └── packaging [required: >=20, installed: 26.4]
conda-rattler-solver==0.2.0
└── py-rattler [required: >=0.26.0,<0.27.0a0, installed: 0.26.0]
conda-self==0.3.0
conda-tree==1.2.0
├── colorama [required: Any, installed: 0.4.6]
└── networkx [required: Any, installed: 3.7]
cssselect==1.6.0
Cython==3.3.0
cytoolz==1.1.0
└── toolz [required: >=0.8.0, installed: 1.1.0]
dash==4.5.2
├── comm [required: Any, installed: 0.2.3]
├── Flask [required: >=1.0.4, installed: 3.1.3]
│   ├── blinker [required: >=1.9.0, installed: 1.9.0]
│   ├── click [required: >=8.1.3, installed: 8.5.0]
│   ├── itsdangerous [required: >=2.2.0, installed: 2.2.0]
│   ├── Jinja2 [required: >=3.1.2, installed: 3.1.6]
│   │   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
│   ├── MarkupSafe [required: >=2.1.1, installed: 3.0.3]
│   └── Werkzeug [required: >=3.1.0, installed: 3.1.9]
│       └── MarkupSafe [required: >=2.1.1, installed: 3.0.3]
├── importlib_metadata [required: Any, installed: 9.0.1]
│   └── zipp [required: >=3.20, installed: 4.1.0]
├── janus [required: >=1.0.0, installed: 2.1.1]
├── nest_asyncio [required: Any, installed: 1.6.0]
├── plotly [required: >=5.0.0, installed: 7.2.0]
│   ├── narwhals [required: >=1.15.1, installed: 2.26.0]
│   └── packaging [required: Any, installed: 26.4]
├── pydantic [required: >=2.10, installed: 2.13.5]
│   ├── annotated-types [required: >=0.6.0, installed: 0.8.0]
│   ├── pydantic_core [required: ==2.46.5, installed: 2.46.5]
│   │   └── typing_extensions [required: >=4.14.1, installed: 4.16.0]
│   ├── typing_extensions [required: >=4.14.1, installed: 4.16.0]
│   └── typing-inspection [required: >=0.4.2, installed: 0.4.4]
│       └── typing_extensions [required: >=4.15.0, installed: 4.16.0]
├── requests [required: Any, installed: 2.34.2]
│   ├── certifi [required: >=2023.5.7, installed: 2026.7.22]
│   ├── charset-normalizer [required: >=2,<4, installed: 3.5.1]
│   ├── idna [required: >=2.5,<4, installed: 3.20]
│   └── urllib3 [required: >=1.26,<3, installed: 2.8.0]
├── retrying [required: Any, installed: 1.4.2]
├── setuptools [required: Any, installed: 84.0.0]
├── typing_extensions [required: >=4.1.1, installed: 4.16.0]
└── Werkzeug [required: Any, installed: 3.1.9] (*)
distributed==2026.8.0
├── click [required: >=8.0, installed: 8.5.0]
├── cloudpickle [required: >=3.0.0, installed: 3.1.2]
├── dask [required: >=2026.8.0,<2026.8.1, installed: 2026.8.0]
│   ├── click [required: >=8.1, installed: 8.5.0]
│   ├── cloudpickle [required: >=3.0.0, installed: 3.1.2]
│   ├── fsspec [required: >=2021.9.0, installed: 2026.9.0]
│   ├── packaging [required: >=20.0, installed: 26.4]
│   ├── partd [required: >=1.4.0, installed: 1.4.2]
│   │   ├── locket [required: Any, installed: 1.0.0]
│   │   └── toolz [required: Any, installed: 1.1.0]
│   ├── PyYAML [required: >=5.4.1, installed: 6.0.3]
│   └── toolz [required: >=0.12.0, installed: 1.1.0]
├── Jinja2 [required: >=2.10.3, installed: 3.1.6]
│   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
├── locket [required: >=1.0.0, installed: 1.0.0]
├── msgpack [required: >=1.0.2, installed: 1.2.2]
├── packaging [required: >=20.0, installed: 26.4]
├── psutil [required: >=5.8.0, installed: 7.2.2]
├── PyYAML [required: >=5.4.1, installed: 6.0.3]
├── sortedcontainers [required: >=2.0.5, installed: 2.4.0]
├── tblib [required: >=1.6.0,!=3.2.0,!=3.2.1, installed: 3.2.2]
├── toolz [required: >=0.12.0, installed: 1.1.0]
├── tornado [required: >=6.2.0, installed: 6.5.10]
└── zict [required: >=3.0.0, installed: 3.0.0]
emcee==3.1.6
└── numpy [required: Any, installed: 2.5.3]
exceptiongroup==1.3.2
flake8==7.5.0
├── mccabe [required: >=0.7.0,<0.8.0, installed: 0.7.0]
├── pycodestyle [required: >=2.15.0,<2.16.0, installed: 2.15.0]
└── pyflakes [required: >=4.1.0,<4.2.0, installed: 4.1.0]
gatspy==0.3
gmpy2==2.3.1
gwcs==1.0.4
├── asdf [required: >=4.0.0, installed: 6.0.0]
│   ├── asdf_standard [required: >=1.1.0, installed: 1.5.0]
│   ├── attrs [required: >=22.2.0, installed: 26.1.0]
│   ├── jmespath [required: >=0.6.2, installed: 1.1.0]
│   ├── numpy [required: >=1.22, installed: 2.5.3]
│   ├── packaging [required: >=19, installed: 26.4]
│   ├── PyYAML [required: >=6.0, installed: 6.0.3]
│   ├── semantic-version [required: >=2.8, installed: 2.10.0]
│   └── typing_extensions [required: >=4.16, installed: 4.16.0]
├── asdf-astropy [required: >=0.8.0, installed: 0.12.0]
│   ├── asdf [required: >=3.3.0, installed: 6.0.0] (*)
│   ├── asdf_coordinates_schemas [required: >=0.5, installed: 0.5.1]
│   │   ├── asdf [required: >=2.12.1, installed: 6.0.0] (*)
│   │   └── asdf_standard [required: >=1.1.0, installed: 1.5.0]
│   ├── asdf_standard [required: >=1.5.0, installed: 1.5.0]
│   ├── asdf_transform_schemas [required: >=0.6, installed: 0.6.0]
│   │   └── asdf_standard [required: >=1.1.0, installed: 1.5.0]
│   ├── astropy [required: >=6.1, installed: 8.0.3]
│   │   ├── astropy-iers-data [required: >=0.2026.10.19.0.52.1, installed: 0.2026.12.14.0.39.43]
│   │   ├── numpy [required: >=2.0, installed: 2.5.3]
│   │   ├── packaging [required: >=25.0, installed: 26.4]
│   │   ├── pyerfa [required: >=2.0.1.3, installed: 2.0.1.5]
│   │   │   └── numpy [required: >=1.19.3, installed: 2.5.3]
│   │   └── PyYAML [required: >=6.0.0, installed: 6.0.3]
│   ├── numpy [required: >=1.26.4, installed: 2.5.3]
│   └── packaging [required: >=19, installed: 26.4]
├── asdf_wcs_schemas [required: >=0.5.0, installed: 0.5.0]
│   ├── asdf_coordinates_schemas [required: >=0.4.0, installed: 0.5.1] (*)
│   ├── asdf_standard [required: >=1.1.0, installed: 1.5.0]
│   └── asdf_transform_schemas [required: >=0.6.0, installed: 0.6.0] (*)
├── astropy [required: >=7.0, installed: 8.0.3] (*)
├── numpy [required: >=2.0, installed: 2.5.3]
└── scipy [required: >=1.14.1, installed: 1.18.1]
    └── numpy [required: >=2.0.0,<2.8, installed: 2.5.3]
h2==4.4.1
├── hpack [required: >=4.2,<5, installed: 4.2.0]
└── hyperframe [required: >=6.1,<7, installed: 6.1.0]
hdf5plugin==7.1.0
└── h5py [required: >=3.0.0, installed: 3.16.0]
    └── numpy [required: >=1.21.2, installed: 2.5.3]
hickle==5.0.4
├── h5py [required: >=2.10.0, installed: 3.16.0]
│   └── numpy [required: >=1.21.2, installed: 2.5.3]
├── numpy [required: >=1.8,!=1.20, installed: 2.5.3]
└── six [required: Any, installed: 1.17.0]
importlib_resources==7.1.0
ipydatagrid==1.4.0
├── bqplot [required: >=0.11.6, installed: 0.13.1]
│   ├── bqscales [required: >=0.3.3,<0.4, installed: 0.3.7]
│   │   ├── ipywidgets [required: >=8.0.1,<9, installed: 8.1.9]
│   │   │   ├── comm [required: >=0.1.3, installed: 0.2.3]
│   │   │   ├── ipython [required: >=6.1.0, installed: 9.17.1]
│   │   │   │   ├── ipython_pygments_lexers [required: >=1.0.0, installed: 1.1.1]
│   │   │   │   │   └── Pygments [required: Any, installed: 2.21.0]
│   │   │   │   ├── jedi [required: >=0.18.2, installed: 0.20.0]
│   │   │   │   │   └── parso [required: >=0.8.6,<0.9.0, installed: 0.8.7]
│   │   │   │   ├── matplotlib-inline [required: >=0.1.6, installed: 0.2.2]
│   │   │   │   │   └── traitlets [required: Any, installed: 5.16.1]
│   │   │   │   ├── pexpect [required: >4.6, installed: 4.9.0]
│   │   │   │   │   └── ptyprocess [required: >=0.5, installed: 0.7.0]
│   │   │   │   ├── prompt_toolkit [required: >=3.0.41,<3.1.0, installed: 3.0.53]
│   │   │   │   │   └── wcwidth [required: >=0.1.4, installed: 0.9.1]
│   │   │   │   ├── psutil [required: >=7, installed: 7.2.2]
│   │   │   │   ├── Pygments [required: >=2.14.0, installed: 2.21.0]
│   │   │   │   ├── stack_data [required: >=0.6.0, installed: 0.6.3]
│   │   │   │   │   ├── asttokens [required: >=2.1.0, installed: 3.0.2]
│   │   │   │   │   ├── executing [required: >=1.2.0, installed: 2.2.1]
│   │   │   │   │   └── pure_eval [required: Any, installed: 0.2.4]
│   │   │   │   └── traitlets [required: >=5.13.0, installed: 5.16.1]
│   │   │   ├── jupyterlab_widgets [required: ~=3.0.17, installed: 3.0.17]
│   │   │   ├── traitlets [required: >=4.3.1, installed: 5.16.1]
│   │   │   └── widgetsnbextension [required: ~=4.0.16, installed: 4.0.16]
│   │   ├── numpy [required: >=1.10.4, installed: 2.5.3]
│   │   ├── traitlets [required: >=4.3.0, installed: 5.16.1]
│   │   └── traittypes [required: >=0.0.6, installed: 0.2.3]
│   │       └── traitlets [required: >=4.2.2, installed: 5.16.1]
│   ├── ipywidgets [required: >=7.5.0,<9, installed: 8.1.9] (*)
│   ├── numpy [required: >=1.10.4, installed: 2.5.3]
│   ├── pandas [required: >=1.0.0, installed: 2.3.3]
│   │   ├── numpy [required: >=1.26.0, installed: 2.5.3]
│   │   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0]
│   │   │   └── six [required: >=1.5, installed: 1.17.0]
│   │   ├── pytz [required: >=2020.1, installed: 2026.6]
│   │   └── tzdata [required: >=2022.7, installed: 2026.4]
│   ├── traitlets [required: >=4.3.0, installed: 5.16.1]
│   └── traittypes [required: >=0.0.6, installed: 0.2.3] (*)
├── ipywidgets [required: >=7.6,<9, installed: 8.1.9] (*)
├── pandas [required: >=1.3.5, installed: 2.3.3] (*)
└── py2vega [required: >=0.5, installed: 0.7.0]
    └── gast [required: >=0.7.0,<0.8, installed: 0.7.0]
ipympl==0.10.0
├── ipython [required: <10, installed: 9.17.1]
│   ├── ipython_pygments_lexers [required: >=1.0.0, installed: 1.1.1]
│   │   └── Pygments [required: Any, installed: 2.21.0]
│   ├── jedi [required: >=0.18.2, installed: 0.20.0]
│   │   └── parso [required: >=0.8.6,<0.9.0, installed: 0.8.7]
│   ├── matplotlib-inline [required: >=0.1.6, installed: 0.2.2]
│   │   └── traitlets [required: Any, installed: 5.16.1]
│   ├── pexpect [required: >4.6, installed: 4.9.0]
│   │   └── ptyprocess [required: >=0.5, installed: 0.7.0]
│   ├── prompt_toolkit [required: >=3.0.41,<3.1.0, installed: 3.0.53]
│   │   └── wcwidth [required: >=0.1.4, installed: 0.9.1]
│   ├── psutil [required: >=7, installed: 7.2.2]
│   ├── Pygments [required: >=2.14.0, installed: 2.21.0]
│   ├── stack_data [required: >=0.6.0, installed: 0.6.3]
│   │   ├── asttokens [required: >=2.1.0, installed: 3.0.2]
│   │   ├── executing [required: >=1.2.0, installed: 2.2.1]
│   │   └── pure_eval [required: Any, installed: 0.2.4]
│   └── traitlets [required: >=5.13.0, installed: 5.16.1]
├── ipywidgets [required: >=7.6.0,<9, installed: 8.1.9]
│   ├── comm [required: >=0.1.3, installed: 0.2.3]
│   ├── ipython [required: >=6.1.0, installed: 9.17.1] (*)
│   ├── jupyterlab_widgets [required: ~=3.0.17, installed: 3.0.17]
│   ├── traitlets [required: >=4.3.1, installed: 5.16.1]
│   └── widgetsnbextension [required: ~=4.0.16, installed: 4.0.16]
├── matplotlib [required: >=3.5.0,<4, installed: 3.10.9]
│   ├── contourpy [required: >=1.0.1, installed: 1.4.0]
│   │   └── numpy [required: >=2.0, installed: 2.5.3]
│   ├── cycler [required: >=0.10, installed: 0.12.1]
│   ├── fonttools [required: >=4.22.0, installed: 4.66.0]
│   ├── kiwisolver [required: >=1.3.1, installed: 1.5.1]
│   ├── numpy [required: >=1.23, installed: 2.5.3]
│   ├── packaging [required: >=20.0, installed: 26.4]
│   ├── pillow [required: >=8, installed: 12.3.0]
│   ├── pyparsing [required: >=3, installed: 3.3.3]
│   └── python-dateutil [required: >=2.7, installed: 2.9.0.post0]
│       └── six [required: >=1.5, installed: 1.17.0]
├── numpy [required: Any, installed: 2.5.3]
├── pillow [required: Any, installed: 12.3.0]
└── traitlets [required: <6, installed: 5.16.1]
ipyparallel==9.2.0
├── decorator [required: Any, installed: 5.3.2]
├── ipykernel [required: >=6.9.1, installed: 7.3.0]
│   ├── comm [required: >=0.1.1, installed: 0.2.3]
│   ├── debugpy [required: >=1.6.5, installed: 1.8.22]
│   ├── ipython [required: >=7.23.1, installed: 9.17.1]
│   │   ├── ipython_pygments_lexers [required: >=1.0.0, installed: 1.1.1]
│   │   │   └── Pygments [required: Any, installed: 2.21.0]
│   │   ├── jedi [required: >=0.18.2, installed: 0.20.0]
│   │   │   └── parso [required: >=0.8.6,<0.9.0, installed: 0.8.7]
│   │   ├── matplotlib-inline [required: >=0.1.6, installed: 0.2.2]
│   │   │   └── traitlets [required: Any, installed: 5.16.1]
│   │   ├── pexpect [required: >4.6, installed: 4.9.0]
│   │   │   └── ptyprocess [required: >=0.5, installed: 0.7.0]
│   │   ├── prompt_toolkit [required: >=3.0.41,<3.1.0, installed: 3.0.53]
│   │   │   └── wcwidth [required: >=0.1.4, installed: 0.9.1]
│   │   ├── psutil [required: >=7, installed: 7.2.2]
│   │   ├── Pygments [required: >=2.14.0, installed: 2.21.0]
│   │   ├── stack_data [required: >=0.6.0, installed: 0.6.3]
│   │   │   ├── asttokens [required: >=2.1.0, installed: 3.0.2]
│   │   │   ├── executing [required: >=1.2.0, installed: 2.2.1]
│   │   │   └── pure_eval [required: Any, installed: 0.2.4]
│   │   └── traitlets [required: >=5.13.0, installed: 5.16.1]
│   ├── jupyter_client [required: >=8.9.0, installed: 8.10.0]
│   │   ├── jupyter_core [required: >=5.1, installed: 5.9.1]
│   │   │   ├── platformdirs [required: >=2.5, installed: 4.12.0]
│   │   │   └── traitlets [required: >=5.3, installed: 5.16.1]
│   │   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0]
│   │   │   └── six [required: >=1.5, installed: 1.17.0]
│   │   ├── pyzmq [required: >=25.0, installed: 27.2.0]
│   │   ├── tornado [required: >=6.4.1, installed: 6.5.10]
│   │   ├── traitlets [required: >=5.3, installed: 5.16.1]
│   │   └── typing_extensions [required: >=4.13.0, installed: 4.16.0]
│   ├── jupyter_core [required: >=5.1,!=6.0.*, installed: 5.9.1] (*)
│   ├── matplotlib-inline [required: >=0.1, installed: 0.2.2] (*)
│   ├── nest-asyncio2 [required: >=1.7.0, installed: 1.7.3]
│   ├── packaging [required: >=22, installed: 26.4]
│   ├── psutil [required: >=5.7, installed: 7.2.2]
│   ├── pyzmq [required: >=25, installed: 27.2.0]
│   ├── tornado [required: >=6.4.1, installed: 6.5.10]
│   └── traitlets [required: >=5.4.0, installed: 5.16.1]
├── ipython [required: >=5, installed: 9.17.1] (*)
├── jupyter_client [required: >=7, installed: 8.10.0] (*)
├── psutil [required: Any, installed: 7.2.2]
├── python-dateutil [required: >=2.1, installed: 2.9.0.post0] (*)
├── pyzmq [required: >=25, installed: 27.2.0]
├── tornado [required: >=6.1, installed: 6.5.10]
├── tqdm [required: Any, installed: 4.70.1]
└── traitlets [required: >=5, installed: 5.16.1]
jplephem==2.24
└── numpy [required: Any, installed: 2.5.3]
jupyter-resource-usage==1.3.0
├── jupyter_server [required: >=2.0, installed: 2.21.1]
│   ├── anyio [required: >=3.1.0, installed: 4.15.1]
│   │   ├── idna [required: >=2.8, installed: 3.20]
│   │   └── typing_extensions [required: >=4.16.0, installed: 4.16.0]
│   ├── argon2-cffi [required: >=21.1, installed: 25.1.0]
│   │   └── argon2-cffi-bindings [required: Any, installed: 26.1.0]
│   │       └── cffi [required: >=1.0.1, installed: 2.1.1]
│   │           └── pycparser [required: Any, installed: 3.0]
│   ├── Jinja2 [required: >=3.0.3, installed: 3.1.6]
│   │   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
│   ├── jupyter_client [required: >=7.4.4, installed: 8.10.0]
│   │   ├── jupyter_core [required: >=5.1, installed: 5.9.1]
│   │   │   ├── platformdirs [required: >=2.5, installed: 4.12.0]
│   │   │   └── traitlets [required: >=5.3, installed: 5.16.1]
│   │   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0]
│   │   │   └── six [required: >=1.5, installed: 1.17.0]
│   │   ├── pyzmq [required: >=25.0, installed: 27.2.0]
│   │   ├── tornado [required: >=6.4.1, installed: 6.5.10]
│   │   ├── traitlets [required: >=5.3, installed: 5.16.1]
│   │   └── typing_extensions [required: >=4.13.0, installed: 4.16.0]
│   ├── jupyter_core [required: >=4.12,!=5.0.*, installed: 5.9.1] (*)
│   ├── jupyter-events [required: >=0.11.0, installed: 0.12.1]
│   │   ├── jsonschema [required: >=4.18.0, installed: 4.26.0]
│   │   │   ├── attrs [required: >=22.2.0, installed: 26.1.0]
│   │   │   ├── fqdn [required: Any, installed: 1.5.1, extra: format-nongpl]
│   │   │   ├── idna [required: Any, installed: 3.20, extra: format-nongpl]
│   │   │   ├── isoduration [required: Any, installed: 20.11.0, extra: format-nongpl]
│   │   │   │   └── arrow [required: >=0.15.0, installed: 1.4.0]
│   │   │   │       ├── python-dateutil [required: >=2.7.0, installed: 2.9.0.post0] (*)
│   │   │   │       └── tzdata [required: Any, installed: 2026.4]
│   │   │   ├── jsonpointer [required: >1.13, installed: 3.1.1, extra: format-nongpl]
│   │   │   ├── jsonschema-specifications [required: >=2023.3.6, installed: 2025.9.1]
│   │   │   │   └── referencing [required: >=0.31.0, installed: 0.37.0]
│   │   │   │       ├── attrs [required: >=22.2.0, installed: 26.1.0]
│   │   │   │       └── rpds-py [required: >=0.7.0, installed: 2026.6.3]
│   │   │   ├── referencing [required: >=0.28.4, installed: 0.37.0] (*)
│   │   │   ├── rfc3339_validator [required: Any, installed: 0.1.4, extra: format-nongpl]
│   │   │   │   └── six [required: Any, installed: 1.17.0]
│   │   │   ├── rfc3986-validator [required: >0.1.0, installed: 0.1.1, extra: format-nongpl]
│   │   │   ├── rfc3987-syntax [required: >=1.1.0, installed: 1.1.0, extra: format-nongpl]
│   │   │   │   └── lark [required: >=1.2.2, installed: 1.3.1]
│   │   │   ├── rpds-py [required: >=0.25.0, installed: 2026.6.3]
│   │   │   ├── uri-template [required: Any, installed: 1.3.0, extra: format-nongpl]
│   │   │   └── webcolors [required: >=24.6.0, installed: 25.10.0, extra: format-nongpl]
│   │   ├── packaging [required: Any, installed: 26.4]
│   │   ├── python-json-logger [required: >=2.0.4, installed: 4.2.0]
│   │   ├── PyYAML [required: >=5.3, installed: 6.0.3]
│   │   ├── referencing [required: Any, installed: 0.37.0] (*)
│   │   ├── rfc3339_validator [required: Any, installed: 0.1.4] (*)
│   │   ├── rfc3986-validator [required: >=0.1.1, installed: 0.1.1]
│   │   └── traitlets [required: >=5.3, installed: 5.16.1]
│   ├── jupyter_server_terminals [required: >=0.4.4, installed: 0.5.4]
│   │   └── terminado [required: >=0.8.3, installed: 0.18.1]
│   │       ├── ptyprocess [required: Any, installed: 0.7.0]
│   │       └── tornado [required: >=6.1.0, installed: 6.5.10]
│   ├── nbconvert [required: >=6.4.4, installed: 7.17.1]
│   │   ├── beautifulsoup4 [required: Any, installed: 4.15.0]
│   │   │   ├── soupsieve [required: >=1.6.1, installed: 2.10]
│   │   │   └── typing_extensions [required: >=4.0.0, installed: 4.16.0]
│   │   ├── bleach [required: !=5.0.0, installed: 6.4.0]
│   │   │   ├── tinycss2 [required: >=1.1.0, installed: 1.4.0, extra: css]
│   │   │   │   └── webencodings [required: >=0.4, installed: 0.5.1]
│   │   │   └── webencodings [required: Any, installed: 0.5.1]
│   │   ├── defusedxml [required: Any, installed: 0.7.1]
│   │   ├── Jinja2 [required: >=3.0, installed: 3.1.6] (*)
│   │   ├── jupyter_core [required: >=4.7, installed: 5.9.1] (*)
│   │   ├── jupyterlab_pygments [required: Any, installed: 0.3.0]
│   │   ├── MarkupSafe [required: >=2.0, installed: 3.0.3]
│   │   ├── mistune [required: >=2.0.3,<4, installed: 3.3.4]
│   │   ├── nbclient [required: >=0.5.0, installed: 0.11.0]
│   │   │   ├── jupyter_client [required: >=7.0.0, installed: 8.10.0] (*)
│   │   │   ├── jupyter_core [required: >=5.4.0, installed: 5.9.1] (*)
│   │   │   ├── nbformat [required: >=5.2.0, installed: 5.11.1]
│   │   │   │   ├── fastjsonschema [required: >=2.15, installed: 2.22.2]
│   │   │   │   ├── jsonschema [required: >=2.6, installed: 4.26.0] (*)
│   │   │   │   ├── jupyter_core [required: >=4.12,!=5.0.*, installed: 5.9.1] (*)
│   │   │   │   └── traitlets [required: >=5.1, installed: 5.16.1]
│   │   │   └── traitlets [required: >=5.13, installed: 5.16.1]
│   │   ├── nbformat [required: >=5.7, installed: 5.11.1] (*)
│   │   ├── packaging [required: Any, installed: 26.4]
│   │   ├── pandocfilters [required: >=1.4.1, installed: 1.5.0]
│   │   ├── Pygments [required: >=2.4.1, installed: 2.21.0]
│   │   └── traitlets [required: >=5.1, installed: 5.16.1]
│   ├── nbformat [required: >=5.3.0, installed: 5.11.1] (*)
│   ├── packaging [required: >=22.0, installed: 26.4]
│   ├── prometheus_client [required: >=0.9, installed: 0.26.0]
│   ├── pyzmq [required: >=24, installed: 27.2.0]
│   ├── Send2Trash [required: >=1.8.2, installed: 2.1.0]
│   ├── terminado [required: >=0.8.3, installed: 0.18.1] (*)
│   ├── tornado [required: >=6.2.0, installed: 6.5.10]
│   ├── traitlets [required: >=5.6.0, installed: 5.16.1]
│   └── websocket-client [required: >=1.7, installed: 1.9.2]
├── prometheus_client [required: Any, installed: 0.26.0]
├── psutil [required: >=5.6, installed: 7.2.2]
└── pyzmq [required: >=19, installed: 27.2.0]
jupyterhub==6.0.1
├── aiodns [required: Any, installed: 4.0.4]
│   └── pycares [required: >=5.0.0,<6, installed: 5.0.1]
│       └── cffi [required: >=1.5.0, installed: 2.1.1]
│           └── pycparser [required: Any, installed: 3.0]
├── aiohttp [required: Any, installed: 3.14.3]
│   ├── aiohappyeyeballs [required: >=2.5.0, installed: 2.7.1]
│   ├── aiosignal [required: >=1.4.0, installed: 1.4.0]
│   │   └── frozenlist [required: >=1.1.0, installed: 1.8.0]
│   ├── attrs [required: >=17.3.0, installed: 26.1.0]
│   ├── frozenlist [required: >=1.1.1, installed: 1.8.0]
│   ├── multidict [required: >=4.5,<7.0, installed: 6.7.1]
│   ├── propcache [required: >=0.2.0, installed: 0.5.2]
│   └── yarl [required: >=1.17.0,<2.0, installed: 1.24.5]
│       ├── idna [required: >=2.0, installed: 3.20]
│       ├── multidict [required: >=4.0, installed: 6.7.1]
│       └── propcache [required: >=0.2.1, installed: 0.5.2]
├── alembic [required: >=1.4, installed: 1.20.0]
│   ├── Mako [required: Any, installed: 1.4.3]
│   │   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
│   ├── SQLAlchemy [required: >=2.0, installed: 2.1.1]
│   │   └── typing_extensions [required: >=4.6.0, installed: 4.16.0]
│   └── typing_extensions [required: >=4.12, installed: 4.16.0]
├── certipy [required: >=0.1.2, installed: 0.2.3]
│   └── cryptography [required: Any, installed: 50.0.1]
│       └── cffi [required: >=2.0.0, installed: 2.1.1] (*)
├── idna [required: Any, installed: 3.20]
├── Jinja2 [required: >=2.11.0, installed: 3.1.6]
│   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
├── jupyter-events [required: >=0.11.0, installed: 0.12.1]
│   ├── jsonschema [required: >=4.18.0, installed: 4.26.0]
│   │   ├── attrs [required: >=22.2.0, installed: 26.1.0]
│   │   ├── fqdn [required: Any, installed: 1.5.1, extra: format-nongpl]
│   │   ├── idna [required: Any, installed: 3.20, extra: format-nongpl]
│   │   ├── isoduration [required: Any, installed: 20.11.0, extra: format-nongpl]
│   │   │   └── arrow [required: >=0.15.0, installed: 1.4.0]
│   │   │       ├── python-dateutil [required: >=2.7.0, installed: 2.9.0.post0]
│   │   │       │   └── six [required: >=1.5, installed: 1.17.0]
│   │   │       └── tzdata [required: Any, installed: 2026.4]
│   │   ├── jsonpointer [required: >1.13, installed: 3.1.1, extra: format-nongpl]
│   │   ├── jsonschema-specifications [required: >=2023.3.6, installed: 2025.9.1]
│   │   │   └── referencing [required: >=0.31.0, installed: 0.37.0]
│   │   │       ├── attrs [required: >=22.2.0, installed: 26.1.0]
│   │   │       └── rpds-py [required: >=0.7.0, installed: 2026.6.3]
│   │   ├── referencing [required: >=0.28.4, installed: 0.37.0] (*)
│   │   ├── rfc3339_validator [required: Any, installed: 0.1.4, extra: format-nongpl]
│   │   │   └── six [required: Any, installed: 1.17.0]
│   │   ├── rfc3986-validator [required: >0.1.0, installed: 0.1.1, extra: format-nongpl]
│   │   ├── rfc3987-syntax [required: >=1.1.0, installed: 1.1.0, extra: format-nongpl]
│   │   │   └── lark [required: >=1.2.2, installed: 1.3.1]
│   │   ├── rpds-py [required: >=0.25.0, installed: 2026.6.3]
│   │   ├── uri-template [required: Any, installed: 1.3.0, extra: format-nongpl]
│   │   └── webcolors [required: >=24.6.0, installed: 25.10.0, extra: format-nongpl]
│   ├── packaging [required: Any, installed: 26.4]
│   ├── python-json-logger [required: >=2.0.4, installed: 4.2.0]
│   ├── PyYAML [required: >=5.3, installed: 6.0.3]
│   ├── referencing [required: Any, installed: 0.37.0] (*)
│   ├── rfc3339_validator [required: Any, installed: 0.1.4] (*)
│   ├── rfc3986-validator [required: >=0.1.1, installed: 0.1.1]
│   └── traitlets [required: >=5.3, installed: 5.16.1]
├── oauthlib [required: >=3.0, installed: 4.0.0]
├── packaging [required: Any, installed: 26.4]
├── pamela [required: >=1.1.0, installed: 1.2.0]
├── prometheus_client [required: >=0.5.0, installed: 0.26.0]
├── pydantic [required: >=2, installed: 2.13.5]
│   ├── annotated-types [required: >=0.6.0, installed: 0.8.0]
│   ├── pydantic_core [required: ==2.46.5, installed: 2.46.5]
│   │   └── typing_extensions [required: >=4.14.1, installed: 4.16.0]
│   ├── typing_extensions [required: >=4.14.1, installed: 4.16.0]
│   └── typing-inspection [required: >=0.4.2, installed: 0.4.4]
│       └── typing_extensions [required: >=4.15.0, installed: 4.16.0]
├── python-dateutil [required: Any, installed: 2.9.0.post0] (*)
├── requests [required: Any, installed: 2.34.2]
│   ├── certifi [required: >=2023.5.7, installed: 2026.7.22]
│   ├── charset-normalizer [required: >=2,<4, installed: 3.5.1]
│   ├── idna [required: >=2.5,<4, installed: 3.20]
│   └── urllib3 [required: >=1.26,<3, installed: 2.8.0]
├── SQLAlchemy [required: >=1.4.1, installed: 2.1.1] (*)
├── tornado [required: >=6.5, installed: 6.5.10]
└── traitlets [required: >=5.4, installed: 5.16.1]
jupyterlab_a11y_checker==0.2.9
jupyterlab_git==0.54.1
├── jupyter_server [required: >=2.0.1,<3, installed: 2.21.1]
│   ├── anyio [required: >=3.1.0, installed: 4.15.1]
│   │   ├── idna [required: >=2.8, installed: 3.20]
│   │   └── typing_extensions [required: >=4.16.0, installed: 4.16.0]
│   ├── argon2-cffi [required: >=21.1, installed: 25.1.0]
│   │   └── argon2-cffi-bindings [required: Any, installed: 26.1.0]
│   │       └── cffi [required: >=1.0.1, installed: 2.1.1]
│   │           └── pycparser [required: Any, installed: 3.0]
│   ├── Jinja2 [required: >=3.0.3, installed: 3.1.6]
│   │   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
│   ├── jupyter_client [required: >=7.4.4, installed: 8.10.0]
│   │   ├── jupyter_core [required: >=5.1, installed: 5.9.1]
│   │   │   ├── platformdirs [required: >=2.5, installed: 4.12.0]
│   │   │   └── traitlets [required: >=5.3, installed: 5.16.1]
│   │   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0]
│   │   │   └── six [required: >=1.5, installed: 1.17.0]
│   │   ├── pyzmq [required: >=25.0, installed: 27.2.0]
│   │   ├── tornado [required: >=6.4.1, installed: 6.5.10]
│   │   ├── traitlets [required: >=5.3, installed: 5.16.1]
│   │   └── typing_extensions [required: >=4.13.0, installed: 4.16.0]
│   ├── jupyter_core [required: >=4.12,!=5.0.*, installed: 5.9.1] (*)
│   ├── jupyter-events [required: >=0.11.0, installed: 0.12.1]
│   │   ├── jsonschema [required: >=4.18.0, installed: 4.26.0]
│   │   │   ├── attrs [required: >=22.2.0, installed: 26.1.0]
│   │   │   ├── fqdn [required: Any, installed: 1.5.1, extra: format-nongpl]
│   │   │   ├── idna [required: Any, installed: 3.20, extra: format-nongpl]
│   │   │   ├── isoduration [required: Any, installed: 20.11.0, extra: format-nongpl]
│   │   │   │   └── arrow [required: >=0.15.0, installed: 1.4.0]
│   │   │   │       ├── python-dateutil [required: >=2.7.0, installed: 2.9.0.post0] (*)
│   │   │   │       └── tzdata [required: Any, installed: 2026.4]
│   │   │   ├── jsonpointer [required: >1.13, installed: 3.1.1, extra: format-nongpl]
│   │   │   ├── jsonschema-specifications [required: >=2023.3.6, installed: 2025.9.1]
│   │   │   │   └── referencing [required: >=0.31.0, installed: 0.37.0]
│   │   │   │       ├── attrs [required: >=22.2.0, installed: 26.1.0]
│   │   │   │       └── rpds-py [required: >=0.7.0, installed: 2026.6.3]
│   │   │   ├── referencing [required: >=0.28.4, installed: 0.37.0] (*)
│   │   │   ├── rfc3339_validator [required: Any, installed: 0.1.4, extra: format-nongpl]
│   │   │   │   └── six [required: Any, installed: 1.17.0]
│   │   │   ├── rfc3986-validator [required: >0.1.0, installed: 0.1.1, extra: format-nongpl]
│   │   │   ├── rfc3987-syntax [required: >=1.1.0, installed: 1.1.0, extra: format-nongpl]
│   │   │   │   └── lark [required: >=1.2.2, installed: 1.3.1]
│   │   │   ├── rpds-py [required: >=0.25.0, installed: 2026.6.3]
│   │   │   ├── uri-template [required: Any, installed: 1.3.0, extra: format-nongpl]
│   │   │   └── webcolors [required: >=24.6.0, installed: 25.10.0, extra: format-nongpl]
│   │   ├── packaging [required: Any, installed: 26.4]
│   │   ├── python-json-logger [required: >=2.0.4, installed: 4.2.0]
│   │   ├── PyYAML [required: >=5.3, installed: 6.0.3]
│   │   ├── referencing [required: Any, installed: 0.37.0] (*)
│   │   ├── rfc3339_validator [required: Any, installed: 0.1.4] (*)
│   │   ├── rfc3986-validator [required: >=0.1.1, installed: 0.1.1]
│   │   └── traitlets [required: >=5.3, installed: 5.16.1]
│   ├── jupyter_server_terminals [required: >=0.4.4, installed: 0.5.4]
│   │   └── terminado [required: >=0.8.3, installed: 0.18.1]
│   │       ├── ptyprocess [required: Any, installed: 0.7.0]
│   │       └── tornado [required: >=6.1.0, installed: 6.5.10]
│   ├── nbconvert [required: >=6.4.4, installed: 7.17.1]
│   │   ├── beautifulsoup4 [required: Any, installed: 4.15.0]
│   │   │   ├── soupsieve [required: >=1.6.1, installed: 2.10]
│   │   │   └── typing_extensions [required: >=4.0.0, installed: 4.16.0]
│   │   ├── bleach [required: !=5.0.0, installed: 6.4.0]
│   │   │   ├── tinycss2 [required: >=1.1.0, installed: 1.4.0, extra: css]
│   │   │   │   └── webencodings [required: >=0.4, installed: 0.5.1]
│   │   │   └── webencodings [required: Any, installed: 0.5.1]
│   │   ├── defusedxml [required: Any, installed: 0.7.1]
│   │   ├── Jinja2 [required: >=3.0, installed: 3.1.6] (*)
│   │   ├── jupyter_core [required: >=4.7, installed: 5.9.1] (*)
│   │   ├── jupyterlab_pygments [required: Any, installed: 0.3.0]
│   │   ├── MarkupSafe [required: >=2.0, installed: 3.0.3]
│   │   ├── mistune [required: >=2.0.3,<4, installed: 3.3.4]
│   │   ├── nbclient [required: >=0.5.0, installed: 0.11.0]
│   │   │   ├── jupyter_client [required: >=7.0.0, installed: 8.10.0] (*)
│   │   │   ├── jupyter_core [required: >=5.4.0, installed: 5.9.1] (*)
│   │   │   ├── nbformat [required: >=5.2.0, installed: 5.11.1]
│   │   │   │   ├── fastjsonschema [required: >=2.15, installed: 2.22.2]
│   │   │   │   ├── jsonschema [required: >=2.6, installed: 4.26.0] (*)
│   │   │   │   ├── jupyter_core [required: >=4.12,!=5.0.*, installed: 5.9.1] (*)
│   │   │   │   └── traitlets [required: >=5.1, installed: 5.16.1]
│   │   │   └── traitlets [required: >=5.13, installed: 5.16.1]
│   │   ├── nbformat [required: >=5.7, installed: 5.11.1] (*)
│   │   ├── packaging [required: Any, installed: 26.4]
│   │   ├── pandocfilters [required: >=1.4.1, installed: 1.5.0]
│   │   ├── Pygments [required: >=2.4.1, installed: 2.21.0]
│   │   └── traitlets [required: >=5.1, installed: 5.16.1]
│   ├── nbformat [required: >=5.3.0, installed: 5.11.1] (*)
│   ├── packaging [required: >=22.0, installed: 26.4]
│   ├── prometheus_client [required: >=0.9, installed: 0.26.0]
│   ├── pyzmq [required: >=24, installed: 27.2.0]
│   ├── Send2Trash [required: >=1.8.2, installed: 2.1.0]
│   ├── terminado [required: >=0.8.3, installed: 0.18.1] (*)
│   ├── tornado [required: >=6.2.0, installed: 6.5.10]
│   ├── traitlets [required: >=5.6.0, installed: 5.16.1]
│   └── websocket-client [required: >=1.7, installed: 1.9.2]
├── jupyterlab-git-core [required: >=0.52.0, installed: 0.54.1]
│   ├── anyio [required: Any, installed: 4.15.1] (*)
│   ├── nbdime [required: ~=4.0.1, installed: 4.0.4, extra: nbdime]
│   │   ├── colorama [required: Any, installed: 0.4.6]
│   │   ├── GitPython [required: !=2.1.4,!=2.1.5,!=2.1.6, installed: 3.1.62]
│   │   │   └── gitdb [required: >=4.0.1,<5, installed: 4.0.12]
│   │   │       └── smmap [required: >=3.0.1,<6, installed: 5.0.3]
│   │   ├── Jinja2 [required: >=2.9, installed: 3.1.6] (*)
│   │   ├── jupyter_server [required: Any, installed: 2.21.1] (*)
│   │   ├── nbformat [required: Any, installed: 5.11.1] (*)
│   │   ├── Pygments [required: Any, installed: 2.21.0]
│   │   ├── requests [required: Any, installed: 2.34.2]
│   │   │   ├── certifi [required: >=2023.5.7, installed: 2026.7.22]
│   │   │   ├── charset-normalizer [required: >=2,<4, installed: 3.5.1]
│   │   │   ├── idna [required: >=2.5,<4, installed: 3.20]
│   │   │   └── urllib3 [required: >=1.26,<3, installed: 2.8.0]
│   │   └── tornado [required: Any, installed: 6.5.10]
│   ├── nbformat [required: Any, installed: 5.11.1] (*)
│   ├── packaging [required: Any, installed: 26.4]
│   ├── pexpect [required: Any, installed: 4.9.0]
│   │   └── ptyprocess [required: >=0.5, installed: 0.7.0]
│   └── traitlets [required: ~=5.0, installed: 5.16.1]
└── traitlets [required: ~=5.0, installed: 5.16.1]
jupyterlab_h5web==12.9.0
├── h5grove [required: ==4.0.0, installed: 4.0.0]
│   ├── h5py [required: >=3, installed: 3.16.0]
│   │   └── numpy [required: >=1.21.2, installed: 2.5.3]
│   ├── numpy [required: Any, installed: 2.5.3]
│   ├── orjson [required: Any, installed: 3.13.0]
│   ├── tifffile [required: Any, installed: 2026.9.20]
│   │   └── numpy [required: >=2.1, installed: 2.5.3]
│   └── typing_extensions [required: Any, installed: 4.16.0]
├── h5py [required: >=3.5, installed: 3.16.0] (*)
└── jupyter_server [required: >=2.4.0,<3, installed: 2.21.1]
    ├── anyio [required: >=3.1.0, installed: 4.15.1]
    │   ├── idna [required: >=2.8, installed: 3.20]
    │   └── typing_extensions [required: >=4.16.0, installed: 4.16.0]
    ├── argon2-cffi [required: >=21.1, installed: 25.1.0]
    │   └── argon2-cffi-bindings [required: Any, installed: 26.1.0]
    │       └── cffi [required: >=1.0.1, installed: 2.1.1]
    │           └── pycparser [required: Any, installed: 3.0]
    ├── Jinja2 [required: >=3.0.3, installed: 3.1.6]
    │   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
    ├── jupyter_client [required: >=7.4.4, installed: 8.10.0]
    │   ├── jupyter_core [required: >=5.1, installed: 5.9.1]
    │   │   ├── platformdirs [required: >=2.5, installed: 4.12.0]
    │   │   └── traitlets [required: >=5.3, installed: 5.16.1]
    │   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0]
    │   │   └── six [required: >=1.5, installed: 1.17.0]
    │   ├── pyzmq [required: >=25.0, installed: 27.2.0]
    │   ├── tornado [required: >=6.4.1, installed: 6.5.10]
    │   ├── traitlets [required: >=5.3, installed: 5.16.1]
    │   └── typing_extensions [required: >=4.13.0, installed: 4.16.0]
    ├── jupyter_core [required: >=4.12,!=5.0.*, installed: 5.9.1] (*)
    ├── jupyter-events [required: >=0.11.0, installed: 0.12.1]
    │   ├── jsonschema [required: >=4.18.0, installed: 4.26.0]
    │   │   ├── attrs [required: >=22.2.0, installed: 26.1.0]
    │   │   ├── fqdn [required: Any, installed: 1.5.1, extra: format-nongpl]
    │   │   ├── idna [required: Any, installed: 3.20, extra: format-nongpl]
    │   │   ├── isoduration [required: Any, installed: 20.11.0, extra: format-nongpl]
    │   │   │   └── arrow [required: >=0.15.0, installed: 1.4.0]
    │   │   │       ├── python-dateutil [required: >=2.7.0, installed: 2.9.0.post0] (*)
    │   │   │       └── tzdata [required: Any, installed: 2026.4]
    │   │   ├── jsonpointer [required: >1.13, installed: 3.1.1, extra: format-nongpl]
    │   │   ├── jsonschema-specifications [required: >=2023.3.6, installed: 2025.9.1]
    │   │   │   └── referencing [required: >=0.31.0, installed: 0.37.0]
    │   │   │       ├── attrs [required: >=22.2.0, installed: 26.1.0]
    │   │   │       └── rpds-py [required: >=0.7.0, installed: 2026.6.3]
    │   │   ├── referencing [required: >=0.28.4, installed: 0.37.0] (*)
    │   │   ├── rfc3339_validator [required: Any, installed: 0.1.4, extra: format-nongpl]
    │   │   │   └── six [required: Any, installed: 1.17.0]
    │   │   ├── rfc3986-validator [required: >0.1.0, installed: 0.1.1, extra: format-nongpl]
    │   │   ├── rfc3987-syntax [required: >=1.1.0, installed: 1.1.0, extra: format-nongpl]
    │   │   │   └── lark [required: >=1.2.2, installed: 1.3.1]
    │   │   ├── rpds-py [required: >=0.25.0, installed: 2026.6.3]
    │   │   ├── uri-template [required: Any, installed: 1.3.0, extra: format-nongpl]
    │   │   └── webcolors [required: >=24.6.0, installed: 25.10.0, extra: format-nongpl]
    │   ├── packaging [required: Any, installed: 26.4]
    │   ├── python-json-logger [required: >=2.0.4, installed: 4.2.0]
    │   ├── PyYAML [required: >=5.3, installed: 6.0.3]
    │   ├── referencing [required: Any, installed: 0.37.0] (*)
    │   ├── rfc3339_validator [required: Any, installed: 0.1.4] (*)
    │   ├── rfc3986-validator [required: >=0.1.1, installed: 0.1.1]
    │   └── traitlets [required: >=5.3, installed: 5.16.1]
    ├── jupyter_server_terminals [required: >=0.4.4, installed: 0.5.4]
    │   └── terminado [required: >=0.8.3, installed: 0.18.1]
    │       ├── ptyprocess [required: Any, installed: 0.7.0]
    │       └── tornado [required: >=6.1.0, installed: 6.5.10]
    ├── nbconvert [required: >=6.4.4, installed: 7.17.1]
    │   ├── beautifulsoup4 [required: Any, installed: 4.15.0]
    │   │   ├── soupsieve [required: >=1.6.1, installed: 2.10]
    │   │   └── typing_extensions [required: >=4.0.0, installed: 4.16.0]
    │   ├── bleach [required: !=5.0.0, installed: 6.4.0]
    │   │   ├── tinycss2 [required: >=1.1.0, installed: 1.4.0, extra: css]
    │   │   │   └── webencodings [required: >=0.4, installed: 0.5.1]
    │   │   └── webencodings [required: Any, installed: 0.5.1]
    │   ├── defusedxml [required: Any, installed: 0.7.1]
    │   ├── Jinja2 [required: >=3.0, installed: 3.1.6] (*)
    │   ├── jupyter_core [required: >=4.7, installed: 5.9.1] (*)
    │   ├── jupyterlab_pygments [required: Any, installed: 0.3.0]
    │   ├── MarkupSafe [required: >=2.0, installed: 3.0.3]
    │   ├── mistune [required: >=2.0.3,<4, installed: 3.3.4]
    │   ├── nbclient [required: >=0.5.0, installed: 0.11.0]
    │   │   ├── jupyter_client [required: >=7.0.0, installed: 8.10.0] (*)
    │   │   ├── jupyter_core [required: >=5.4.0, installed: 5.9.1] (*)
    │   │   ├── nbformat [required: >=5.2.0, installed: 5.11.1]
    │   │   │   ├── fastjsonschema [required: >=2.15, installed: 2.22.2]
    │   │   │   ├── jsonschema [required: >=2.6, installed: 4.26.0] (*)
    │   │   │   ├── jupyter_core [required: >=4.12,!=5.0.*, installed: 5.9.1] (*)
    │   │   │   └── traitlets [required: >=5.1, installed: 5.16.1]
    │   │   └── traitlets [required: >=5.13, installed: 5.16.1]
    │   ├── nbformat [required: >=5.7, installed: 5.11.1] (*)
    │   ├── packaging [required: Any, installed: 26.4]
    │   ├── pandocfilters [required: >=1.4.1, installed: 1.5.0]
    │   ├── Pygments [required: >=2.4.1, installed: 2.21.0]
    │   └── traitlets [required: >=5.1, installed: 5.16.1]
    ├── nbformat [required: >=5.3.0, installed: 5.11.1] (*)
    ├── packaging [required: >=22.0, installed: 26.4]
    ├── prometheus_client [required: >=0.9, installed: 0.26.0]
    ├── pyzmq [required: >=24, installed: 27.2.0]
    ├── Send2Trash [required: >=1.8.2, installed: 2.1.0]
    ├── terminado [required: >=0.8.3, installed: 0.18.1] (*)
    ├── tornado [required: >=6.2.0, installed: 6.5.10]
    ├── traitlets [required: >=5.6.0, installed: 5.16.1]
    └── websocket-client [required: >=1.7, installed: 1.9.2]
libmambapy==2.5.0
lmfit==1.3.4
├── asteval [required: >=1.0, installed: 1.0.10]
├── dill [required: >=0.3.4, installed: 0.4.1]
├── numpy [required: >=1.24, installed: 2.5.3]
├── scipy [required: >=1.10.0, installed: 1.18.1]
│   └── numpy [required: >=2.0.0,<2.8, installed: 2.5.3]
└── uncertainties [required: >=3.2.2, installed: 3.2.3]
lxml==6.1.2
lz4==4.4.5
munkres==1.1.4
nab==0.0.34
├── nab-candidates [required: ==0.0.34, installed: 0.0.34]
│   ├── nab-resolver [required: ==0.0.34, installed: 0.0.34]
│   └── packaging [required: >=26.4, installed: 26.4]
├── nab-index [required: ==0.0.34, installed: 0.0.34]
│   ├── packaging [required: >=26.4, installed: 26.4]
│   ├── truststore [required: >=0.10, installed: 0.10.4, extra: urllib3]
│   └── urllib3 [required: >=2.0, installed: 2.8.0, extra: urllib3]
├── nab-markersets [required: ==0.0.34, installed: 0.0.34]
│   └── packaging [required: >=26.4, installed: 26.4]
├── nab-project [required: ==0.0.34, installed: 0.0.34]
│   ├── installer [required: >=1.1, installed: 1.1.0]
│   ├── nab-candidates [required: ==0.0.34, installed: 0.0.34] (*)
│   ├── nab-index [required: ==0.0.34, installed: 0.0.34] (*)
│   ├── nab-markersets [required: ==0.0.34, installed: 0.0.34] (*)
│   ├── nab-provider [required: ==0.0.34, installed: 0.0.34]
│   │   ├── nab-candidates [required: ==0.0.34, installed: 0.0.34] (*)
│   │   ├── nab-index [required: ==0.0.34, installed: 0.0.34] (*)
│   │   ├── nab-markersets [required: ==0.0.34, installed: 0.0.34] (*)
│   │   ├── nab-resolver [required: ==0.0.34, installed: 0.0.34]
│   │   └── packaging [required: >=26.4, installed: 26.4]
│   ├── nab-resolver [required: ==0.0.34, installed: 0.0.34]
│   ├── packaging [required: >=26.4, installed: 26.4]
│   ├── pyproject_hooks [required: >=1.2, installed: 1.2.0]
│   └── tomli [required: >=2.2, installed: 2.4.1]
├── nab-provider [required: ==0.0.34, installed: 0.0.34] (*)
├── nab-resolver [required: ==0.0.34, installed: 0.0.34]
├── packaging [required: >=26.4, installed: 26.4]
└── tomli [required: >=2.2, installed: 2.4.1]
nbclassic==1.3.3
├── ipykernel [required: Any, installed: 7.3.0]
│   ├── comm [required: >=0.1.1, installed: 0.2.3]
│   ├── debugpy [required: >=1.6.5, installed: 1.8.22]
│   ├── ipython [required: >=7.23.1, installed: 9.17.1]
│   │   ├── ipython_pygments_lexers [required: >=1.0.0, installed: 1.1.1]
│   │   │   └── Pygments [required: Any, installed: 2.21.0]
│   │   ├── jedi [required: >=0.18.2, installed: 0.20.0]
│   │   │   └── parso [required: >=0.8.6,<0.9.0, installed: 0.8.7]
│   │   ├── matplotlib-inline [required: >=0.1.6, installed: 0.2.2]
│   │   │   └── traitlets [required: Any, installed: 5.16.1]
│   │   ├── pexpect [required: >4.6, installed: 4.9.0]
│   │   │   └── ptyprocess [required: >=0.5, installed: 0.7.0]
│   │   ├── prompt_toolkit [required: >=3.0.41,<3.1.0, installed: 3.0.53]
│   │   │   └── wcwidth [required: >=0.1.4, installed: 0.9.1]
│   │   ├── psutil [required: >=7, installed: 7.2.2]
│   │   ├── Pygments [required: >=2.14.0, installed: 2.21.0]
│   │   ├── stack_data [required: >=0.6.0, installed: 0.6.3]
│   │   │   ├── asttokens [required: >=2.1.0, installed: 3.0.2]
│   │   │   ├── executing [required: >=1.2.0, installed: 2.2.1]
│   │   │   └── pure_eval [required: Any, installed: 0.2.4]
│   │   └── traitlets [required: >=5.13.0, installed: 5.16.1]
│   ├── jupyter_client [required: >=8.9.0, installed: 8.10.0]
│   │   ├── jupyter_core [required: >=5.1, installed: 5.9.1]
│   │   │   ├── platformdirs [required: >=2.5, installed: 4.12.0]
│   │   │   └── traitlets [required: >=5.3, installed: 5.16.1]
│   │   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0]
│   │   │   └── six [required: >=1.5, installed: 1.17.0]
│   │   ├── pyzmq [required: >=25.0, installed: 27.2.0]
│   │   ├── tornado [required: >=6.4.1, installed: 6.5.10]
│   │   ├── traitlets [required: >=5.3, installed: 5.16.1]
│   │   └── typing_extensions [required: >=4.13.0, installed: 4.16.0]
│   ├── jupyter_core [required: >=5.1,!=6.0.*, installed: 5.9.1] (*)
│   ├── matplotlib-inline [required: >=0.1, installed: 0.2.2] (*)
│   ├── nest-asyncio2 [required: >=1.7.0, installed: 1.7.3]
│   ├── packaging [required: >=22, installed: 26.4]
│   ├── psutil [required: >=5.7, installed: 7.2.2]
│   ├── pyzmq [required: >=25, installed: 27.2.0]
│   ├── tornado [required: >=6.4.1, installed: 6.5.10]
│   └── traitlets [required: >=5.4.0, installed: 5.16.1]
├── ipython_genutils [required: Any, installed: 0.2.0]
├── nest_asyncio [required: >=1.5, installed: 1.6.0]
└── notebook_shim [required: >=0.2.3, installed: 0.2.4]
    └── jupyter_server [required: >=1.8,<3, installed: 2.21.1]
        ├── anyio [required: >=3.1.0, installed: 4.15.1]
        │   ├── idna [required: >=2.8, installed: 3.20]
        │   └── typing_extensions [required: >=4.16.0, installed: 4.16.0]
        ├── argon2-cffi [required: >=21.1, installed: 25.1.0]
        │   └── argon2-cffi-bindings [required: Any, installed: 26.1.0]
        │       └── cffi [required: >=1.0.1, installed: 2.1.1]
        │           └── pycparser [required: Any, installed: 3.0]
        ├── Jinja2 [required: >=3.0.3, installed: 3.1.6]
        │   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
        ├── jupyter_client [required: >=7.4.4, installed: 8.10.0] (*)
        ├── jupyter_core [required: >=4.12,!=5.0.*, installed: 5.9.1] (*)
        ├── jupyter-events [required: >=0.11.0, installed: 0.12.1]
        │   ├── jsonschema [required: >=4.18.0, installed: 4.26.0]
        │   │   ├── attrs [required: >=22.2.0, installed: 26.1.0]
        │   │   ├── fqdn [required: Any, installed: 1.5.1, extra: format-nongpl]
        │   │   ├── idna [required: Any, installed: 3.20, extra: format-nongpl]
        │   │   ├── isoduration [required: Any, installed: 20.11.0, extra: format-nongpl]
        │   │   │   └── arrow [required: >=0.15.0, installed: 1.4.0]
        │   │   │       ├── python-dateutil [required: >=2.7.0, installed: 2.9.0.post0] (*)
        │   │   │       └── tzdata [required: Any, installed: 2026.4]
        │   │   ├── jsonpointer [required: >1.13, installed: 3.1.1, extra: format-nongpl]
        │   │   ├── jsonschema-specifications [required: >=2023.3.6, installed: 2025.9.1]
        │   │   │   └── referencing [required: >=0.31.0, installed: 0.37.0]
        │   │   │       ├── attrs [required: >=22.2.0, installed: 26.1.0]
        │   │   │       └── rpds-py [required: >=0.7.0, installed: 2026.6.3]
        │   │   ├── referencing [required: >=0.28.4, installed: 0.37.0] (*)
        │   │   ├── rfc3339_validator [required: Any, installed: 0.1.4, extra: format-nongpl]
        │   │   │   └── six [required: Any, installed: 1.17.0]
        │   │   ├── rfc3986-validator [required: >0.1.0, installed: 0.1.1, extra: format-nongpl]
        │   │   ├── rfc3987-syntax [required: >=1.1.0, installed: 1.1.0, extra: format-nongpl]
        │   │   │   └── lark [required: >=1.2.2, installed: 1.3.1]
        │   │   ├── rpds-py [required: >=0.25.0, installed: 2026.6.3]
        │   │   ├── uri-template [required: Any, installed: 1.3.0, extra: format-nongpl]
        │   │   └── webcolors [required: >=24.6.0, installed: 25.10.0, extra: format-nongpl]
        │   ├── packaging [required: Any, installed: 26.4]
        │   ├── python-json-logger [required: >=2.0.4, installed: 4.2.0]
        │   ├── PyYAML [required: >=5.3, installed: 6.0.3]
        │   ├── referencing [required: Any, installed: 0.37.0] (*)
        │   ├── rfc3339_validator [required: Any, installed: 0.1.4] (*)
        │   ├── rfc3986-validator [required: >=0.1.1, installed: 0.1.1]
        │   └── traitlets [required: >=5.3, installed: 5.16.1]
        ├── jupyter_server_terminals [required: >=0.4.4, installed: 0.5.4]
        │   └── terminado [required: >=0.8.3, installed: 0.18.1]
        │       ├── ptyprocess [required: Any, installed: 0.7.0]
        │       └── tornado [required: >=6.1.0, installed: 6.5.10]
        ├── nbconvert [required: >=6.4.4, installed: 7.17.1]
        │   ├── beautifulsoup4 [required: Any, installed: 4.15.0]
        │   │   ├── soupsieve [required: >=1.6.1, installed: 2.10]
        │   │   └── typing_extensions [required: >=4.0.0, installed: 4.16.0]
        │   ├── bleach [required: !=5.0.0, installed: 6.4.0]
        │   │   ├── tinycss2 [required: >=1.1.0, installed: 1.4.0, extra: css]
        │   │   │   └── webencodings [required: >=0.4, installed: 0.5.1]
        │   │   └── webencodings [required: Any, installed: 0.5.1]
        │   ├── defusedxml [required: Any, installed: 0.7.1]
        │   ├── Jinja2 [required: >=3.0, installed: 3.1.6] (*)
        │   ├── jupyter_core [required: >=4.7, installed: 5.9.1] (*)
        │   ├── jupyterlab_pygments [required: Any, installed: 0.3.0]
        │   ├── MarkupSafe [required: >=2.0, installed: 3.0.3]
        │   ├── mistune [required: >=2.0.3,<4, installed: 3.3.4]
        │   ├── nbclient [required: >=0.5.0, installed: 0.11.0]
        │   │   ├── jupyter_client [required: >=7.0.0, installed: 8.10.0] (*)
        │   │   ├── jupyter_core [required: >=5.4.0, installed: 5.9.1] (*)
        │   │   ├── nbformat [required: >=5.2.0, installed: 5.11.1]
        │   │   │   ├── fastjsonschema [required: >=2.15, installed: 2.22.2]
        │   │   │   ├── jsonschema [required: >=2.6, installed: 4.26.0] (*)
        │   │   │   ├── jupyter_core [required: >=4.12,!=5.0.*, installed: 5.9.1] (*)
        │   │   │   └── traitlets [required: >=5.1, installed: 5.16.1]
        │   │   └── traitlets [required: >=5.13, installed: 5.16.1]
        │   ├── nbformat [required: >=5.7, installed: 5.11.1] (*)
        │   ├── packaging [required: Any, installed: 26.4]
        │   ├── pandocfilters [required: >=1.4.1, installed: 1.5.0]
        │   ├── Pygments [required: >=2.4.1, installed: 2.21.0]
        │   └── traitlets [required: >=5.1, installed: 5.16.1]
        ├── nbformat [required: >=5.3.0, installed: 5.11.1] (*)
        ├── packaging [required: >=22.0, installed: 26.4]
        ├── prometheus_client [required: >=0.9, installed: 0.26.0]
        ├── pyzmq [required: >=24, installed: 27.2.0]
        ├── Send2Trash [required: >=1.8.2, installed: 2.1.0]
        ├── terminado [required: >=0.8.3, installed: 0.18.1] (*)
        ├── tornado [required: >=6.2.0, installed: 6.5.10]
        ├── traitlets [required: >=5.6.0, installed: 5.16.1]
        └── websocket-client [required: >=1.7, installed: 1.9.2]
nbgitpuller==1.3.0
├── jupyter_server [required: >=1.10.1, installed: 2.21.1]
│   ├── anyio [required: >=3.1.0, installed: 4.15.1]
│   │   ├── idna [required: >=2.8, installed: 3.20]
│   │   └── typing_extensions [required: >=4.16.0, installed: 4.16.0]
│   ├── argon2-cffi [required: >=21.1, installed: 25.1.0]
│   │   └── argon2-cffi-bindings [required: Any, installed: 26.1.0]
│   │       └── cffi [required: >=1.0.1, installed: 2.1.1]
│   │           └── pycparser [required: Any, installed: 3.0]
│   ├── Jinja2 [required: >=3.0.3, installed: 3.1.6]
│   │   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
│   ├── jupyter_client [required: >=7.4.4, installed: 8.10.0]
│   │   ├── jupyter_core [required: >=5.1, installed: 5.9.1]
│   │   │   ├── platformdirs [required: >=2.5, installed: 4.12.0]
│   │   │   └── traitlets [required: >=5.3, installed: 5.16.1]
│   │   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0]
│   │   │   └── six [required: >=1.5, installed: 1.17.0]
│   │   ├── pyzmq [required: >=25.0, installed: 27.2.0]
│   │   ├── tornado [required: >=6.4.1, installed: 6.5.10]
│   │   ├── traitlets [required: >=5.3, installed: 5.16.1]
│   │   └── typing_extensions [required: >=4.13.0, installed: 4.16.0]
│   ├── jupyter_core [required: >=4.12,!=5.0.*, installed: 5.9.1] (*)
│   ├── jupyter-events [required: >=0.11.0, installed: 0.12.1]
│   │   ├── jsonschema [required: >=4.18.0, installed: 4.26.0]
│   │   │   ├── attrs [required: >=22.2.0, installed: 26.1.0]
│   │   │   ├── fqdn [required: Any, installed: 1.5.1, extra: format-nongpl]
│   │   │   ├── idna [required: Any, installed: 3.20, extra: format-nongpl]
│   │   │   ├── isoduration [required: Any, installed: 20.11.0, extra: format-nongpl]
│   │   │   │   └── arrow [required: >=0.15.0, installed: 1.4.0]
│   │   │   │       ├── python-dateutil [required: >=2.7.0, installed: 2.9.0.post0] (*)
│   │   │   │       └── tzdata [required: Any, installed: 2026.4]
│   │   │   ├── jsonpointer [required: >1.13, installed: 3.1.1, extra: format-nongpl]
│   │   │   ├── jsonschema-specifications [required: >=2023.3.6, installed: 2025.9.1]
│   │   │   │   └── referencing [required: >=0.31.0, installed: 0.37.0]
│   │   │   │       ├── attrs [required: >=22.2.0, installed: 26.1.0]
│   │   │   │       └── rpds-py [required: >=0.7.0, installed: 2026.6.3]
│   │   │   ├── referencing [required: >=0.28.4, installed: 0.37.0] (*)
│   │   │   ├── rfc3339_validator [required: Any, installed: 0.1.4, extra: format-nongpl]
│   │   │   │   └── six [required: Any, installed: 1.17.0]
│   │   │   ├── rfc3986-validator [required: >0.1.0, installed: 0.1.1, extra: format-nongpl]
│   │   │   ├── rfc3987-syntax [required: >=1.1.0, installed: 1.1.0, extra: format-nongpl]
│   │   │   │   └── lark [required: >=1.2.2, installed: 1.3.1]
│   │   │   ├── rpds-py [required: >=0.25.0, installed: 2026.6.3]
│   │   │   ├── uri-template [required: Any, installed: 1.3.0, extra: format-nongpl]
│   │   │   └── webcolors [required: >=24.6.0, installed: 25.10.0, extra: format-nongpl]
│   │   ├── packaging [required: Any, installed: 26.4]
│   │   ├── python-json-logger [required: >=2.0.4, installed: 4.2.0]
│   │   ├── PyYAML [required: >=5.3, installed: 6.0.3]
│   │   ├── referencing [required: Any, installed: 0.37.0] (*)
│   │   ├── rfc3339_validator [required: Any, installed: 0.1.4] (*)
│   │   ├── rfc3986-validator [required: >=0.1.1, installed: 0.1.1]
│   │   └── traitlets [required: >=5.3, installed: 5.16.1]
│   ├── jupyter_server_terminals [required: >=0.4.4, installed: 0.5.4]
│   │   └── terminado [required: >=0.8.3, installed: 0.18.1]
│   │       ├── ptyprocess [required: Any, installed: 0.7.0]
│   │       └── tornado [required: >=6.1.0, installed: 6.5.10]
│   ├── nbconvert [required: >=6.4.4, installed: 7.17.1]
│   │   ├── beautifulsoup4 [required: Any, installed: 4.15.0]
│   │   │   ├── soupsieve [required: >=1.6.1, installed: 2.10]
│   │   │   └── typing_extensions [required: >=4.0.0, installed: 4.16.0]
│   │   ├── bleach [required: !=5.0.0, installed: 6.4.0]
│   │   │   ├── tinycss2 [required: >=1.1.0, installed: 1.4.0, extra: css]
│   │   │   │   └── webencodings [required: >=0.4, installed: 0.5.1]
│   │   │   └── webencodings [required: Any, installed: 0.5.1]
│   │   ├── defusedxml [required: Any, installed: 0.7.1]
│   │   ├── Jinja2 [required: >=3.0, installed: 3.1.6] (*)
│   │   ├── jupyter_core [required: >=4.7, installed: 5.9.1] (*)
│   │   ├── jupyterlab_pygments [required: Any, installed: 0.3.0]
│   │   ├── MarkupSafe [required: >=2.0, installed: 3.0.3]
│   │   ├── mistune [required: >=2.0.3,<4, installed: 3.3.4]
│   │   ├── nbclient [required: >=0.5.0, installed: 0.11.0]
│   │   │   ├── jupyter_client [required: >=7.0.0, installed: 8.10.0] (*)
│   │   │   ├── jupyter_core [required: >=5.4.0, installed: 5.9.1] (*)
│   │   │   ├── nbformat [required: >=5.2.0, installed: 5.11.1]
│   │   │   │   ├── fastjsonschema [required: >=2.15, installed: 2.22.2]
│   │   │   │   ├── jsonschema [required: >=2.6, installed: 4.26.0] (*)
│   │   │   │   ├── jupyter_core [required: >=4.12,!=5.0.*, installed: 5.9.1] (*)
│   │   │   │   └── traitlets [required: >=5.1, installed: 5.16.1]
│   │   │   └── traitlets [required: >=5.13, installed: 5.16.1]
│   │   ├── nbformat [required: >=5.7, installed: 5.11.1] (*)
│   │   ├── packaging [required: Any, installed: 26.4]
│   │   ├── pandocfilters [required: >=1.4.1, installed: 1.5.0]
│   │   ├── Pygments [required: >=2.4.1, installed: 2.21.0]
│   │   └── traitlets [required: >=5.1, installed: 5.16.1]
│   ├── nbformat [required: >=5.3.0, installed: 5.11.1] (*)
│   ├── packaging [required: >=22.0, installed: 26.4]
│   ├── prometheus_client [required: >=0.9, installed: 0.26.0]
│   ├── pyzmq [required: >=24, installed: 27.2.0]
│   ├── Send2Trash [required: >=1.8.2, installed: 2.1.0]
│   ├── terminado [required: >=0.8.3, installed: 0.18.1] (*)
│   ├── tornado [required: >=6.2.0, installed: 6.5.10]
│   ├── traitlets [required: >=5.6.0, installed: 5.16.1]
│   └── websocket-client [required: >=1.7, installed: 1.9.2]
└── tornado [required: Any, installed: 6.5.10]
octave_kernel==1.1.1
├── ipykernel [required: >=6.22.0, installed: 7.3.0]
│   ├── comm [required: >=0.1.1, installed: 0.2.3]
│   ├── debugpy [required: >=1.6.5, installed: 1.8.22]
│   ├── ipython [required: >=7.23.1, installed: 9.17.1]
│   │   ├── ipython_pygments_lexers [required: >=1.0.0, installed: 1.1.1]
│   │   │   └── Pygments [required: Any, installed: 2.21.0]
│   │   ├── jedi [required: >=0.18.2, installed: 0.20.0]
│   │   │   └── parso [required: >=0.8.6,<0.9.0, installed: 0.8.7]
│   │   ├── matplotlib-inline [required: >=0.1.6, installed: 0.2.2]
│   │   │   └── traitlets [required: Any, installed: 5.16.1]
│   │   ├── pexpect [required: >4.6, installed: 4.9.0]
│   │   │   └── ptyprocess [required: >=0.5, installed: 0.7.0]
│   │   ├── prompt_toolkit [required: >=3.0.41,<3.1.0, installed: 3.0.53]
│   │   │   └── wcwidth [required: >=0.1.4, installed: 0.9.1]
│   │   ├── psutil [required: >=7, installed: 7.2.2]
│   │   ├── Pygments [required: >=2.14.0, installed: 2.21.0]
│   │   ├── stack_data [required: >=0.6.0, installed: 0.6.3]
│   │   │   ├── asttokens [required: >=2.1.0, installed: 3.0.2]
│   │   │   ├── executing [required: >=1.2.0, installed: 2.2.1]
│   │   │   └── pure_eval [required: Any, installed: 0.2.4]
│   │   └── traitlets [required: >=5.13.0, installed: 5.16.1]
│   ├── jupyter_client [required: >=8.9.0, installed: 8.10.0]
│   │   ├── jupyter_core [required: >=5.1, installed: 5.9.1]
│   │   │   ├── platformdirs [required: >=2.5, installed: 4.12.0]
│   │   │   └── traitlets [required: >=5.3, installed: 5.16.1]
│   │   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0]
│   │   │   └── six [required: >=1.5, installed: 1.17.0]
│   │   ├── pyzmq [required: >=25.0, installed: 27.2.0]
│   │   ├── tornado [required: >=6.4.1, installed: 6.5.10]
│   │   ├── traitlets [required: >=5.3, installed: 5.16.1]
│   │   └── typing_extensions [required: >=4.13.0, installed: 4.16.0]
│   ├── jupyter_core [required: >=5.1,!=6.0.*, installed: 5.9.1] (*)
│   ├── matplotlib-inline [required: >=0.1, installed: 0.2.2] (*)
│   ├── nest-asyncio2 [required: >=1.7.0, installed: 1.7.3]
│   ├── packaging [required: >=22, installed: 26.4]
│   ├── psutil [required: >=5.7, installed: 7.2.2]
│   ├── pyzmq [required: >=25, installed: 27.2.0]
│   ├── tornado [required: >=6.4.1, installed: 6.5.10]
│   └── traitlets [required: >=5.4.0, installed: 5.16.1]
├── jupyter_client [required: >=8.1.0, installed: 8.10.0] (*)
├── metakernel [required: >=1.0.6, installed: 1.0.7]
│   ├── comm [required: >=0.1.3, installed: 0.2.3]
│   ├── ipykernel [required: >=6.22.0, installed: 7.3.0] (*)
│   ├── jedi [required: >=0.19.0, installed: 0.20.0] (*)
│   ├── jupyter_core [required: >=5.3.1, installed: 5.9.1] (*)
│   └── pexpect [required: >=4.9.0, installed: 4.9.0] (*)
└── rpds-py [required: >=2026.5.1, installed: 2026.6.3]
opencv-python-headless==5.1.0.95
└── numpy [required: >=2, installed: 2.5.3]
openpyxl==3.1.5
└── et_xmlfile [required: Any, installed: 2.0.0]
overrides==7.7.0
photutils==3.1.1
├── astropy [required: >=7.0, installed: 8.0.3]
│   ├── astropy-iers-data [required: >=0.2026.10.19.0.52.1, installed: 0.2026.12.14.0.39.43]
│   ├── numpy [required: >=2.0, installed: 2.5.3]
│   ├── packaging [required: >=25.0, installed: 26.4]
│   ├── pyerfa [required: >=2.0.1.3, installed: 2.0.1.5]
│   │   └── numpy [required: >=1.19.3, installed: 2.5.3]
│   └── PyYAML [required: >=6.0.0, installed: 6.0.3]
├── numpy [required: >=2.0, installed: 2.5.3]
└── scipy [required: >=1.15.0, installed: 1.18.1]
    └── numpy [required: >=2.0.0,<2.8, installed: 2.5.3]
pip==26.2.1
plotnine==0.15.9
├── matplotlib [required: >=3.8.0, installed: 3.10.9]
│   ├── contourpy [required: >=1.0.1, installed: 1.4.0]
│   │   └── numpy [required: >=2.0, installed: 2.5.3]
│   ├── cycler [required: >=0.10, installed: 0.12.1]
│   ├── fonttools [required: >=4.22.0, installed: 4.66.0]
│   ├── kiwisolver [required: >=1.3.1, installed: 1.5.1]
│   ├── numpy [required: >=1.23, installed: 2.5.3]
│   ├── packaging [required: >=20.0, installed: 26.4]
│   ├── pillow [required: >=8, installed: 12.3.0]
│   ├── pyparsing [required: >=3, installed: 3.3.3]
│   └── python-dateutil [required: >=2.7, installed: 2.9.0.post0]
│       └── six [required: >=1.5, installed: 1.17.0]
├── mizani [required: ~=0.14.0, installed: 0.14.6]
│   ├── numpy [required: >=1.23.5, installed: 2.5.3]
│   ├── pandas [required: >=2.2.0, installed: 2.3.3]
│   │   ├── numpy [required: >=1.26.0, installed: 2.5.3]
│   │   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0] (*)
│   │   ├── pytz [required: >=2020.1, installed: 2026.6]
│   │   └── tzdata [required: >=2022.7, installed: 2026.4]
│   └── scipy [required: >=1.8.0, installed: 1.18.1]
│       └── numpy [required: >=2.0.0,<2.8, installed: 2.5.3]
├── numpy [required: >=1.23.5, installed: 2.5.3]
├── pandas [required: >=2.2.0, installed: 2.3.3] (*)
├── scipy [required: >=1.8.0, installed: 1.18.1] (*)
└── statsmodels [required: >=0.14.6, installed: 0.15.0]
    ├── formulaic [required: >=1.1.0, installed: 1.2.2]
    │   ├── interface_meta [required: >=1.2.0, installed: 1.3.0]
    │   ├── narwhals [required: >=1.17, installed: 2.26.0]
    │   ├── numpy [required: >=1.20.0, installed: 2.5.3]
    │   ├── pandas [required: >=1.3, installed: 2.3.3] (*)
    │   ├── scipy [required: >=1.6, installed: 1.18.1] (*)
    │   ├── typing_extensions [required: >=4.2.0, installed: 4.16.0]
    │   └── wrapt [required: >=1.17.0rc1, installed: 2.5.0]
    ├── numpy [required: >=1.23.5,<3, installed: 2.5.3]
    ├── packaging [required: >=21.3, installed: 26.4]
    ├── pandas [required: >=1.4,!=2.1.0, installed: 2.3.3] (*)
    ├── patsy [required: >=0.5.6, installed: 1.0.3]
    │   ├── numpy [required: >=1.4, installed: 2.5.3]
    │   └── packaging [required: Any, installed: 26.4]
    └── scipy [required: >=1.8,!=1.9.2, installed: 1.18.1] (*)
ply==3.11
portalocker==4.4.2
pqdm==0.2.0
├── bounded-pool-executor [required: Any, installed: 0.0.3]
├── tqdm [required: Any, installed: 4.70.1]
└── typing_extensions [required: Any, installed: 4.16.0]
protobuf==6.33.5
pyarrow==23.0.1
PyJWT==2.15.0
pyLDAvis==3.4.1
├── funcy [required: Any, installed: 2.1]
├── gensim [required: Any, installed: 4.4.0]
│   ├── numpy [required: >=1.18.5, installed: 2.5.3]
│   ├── scipy [required: >=1.7.0, installed: 1.18.1]
│   │   └── numpy [required: >=2.0.0,<2.8, installed: 2.5.3]
│   └── smart_open [required: >=1.8.1, installed: 10.0.4]
│       └── wrapt [required: Any, installed: 2.5.0]
├── Jinja2 [required: Any, installed: 3.1.6]
│   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
├── joblib [required: >=1.2.0, installed: 1.6.0]
│   └── cloudpickle [required: >=3.0, installed: 3.1.2]
├── numexpr [required: Any, installed: 2.14.2]
│   └── numpy [required: >=1.26.0, installed: 2.5.3]
├── numpy [required: >=1.24.2, installed: 2.5.3]
├── pandas [required: >=2.0.0, installed: 2.3.3]
│   ├── numpy [required: >=1.26.0, installed: 2.5.3]
│   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0]
│   │   └── six [required: >=1.5, installed: 1.17.0]
│   ├── pytz [required: >=2020.1, installed: 2026.6]
│   └── tzdata [required: >=2022.7, installed: 2026.4]
├── scikit-learn [required: >=1.0.0, installed: 1.9.1]
│   ├── joblib [required: >=1.4.0, installed: 1.6.0] (*)
│   ├── narwhals [required: >=2.0.1, installed: 2.26.0]
│   ├── numpy [required: >=1.24.1, installed: 2.5.3]
│   ├── scipy [required: >=1.10.0, installed: 1.18.1] (*)
│   └── threadpoolctl [required: >=3.5.0, installed: 3.7.0]
├── scipy [required: Any, installed: 1.18.1] (*)
└── setuptools [required: Any, installed: 84.0.0]
pylogit==1.0.1
├── future [required: >=0.16, installed: 1.0.0]
├── numpy [required: >=1.10.2, installed: 2.5.3]
├── pandas [required: >=0.16.2, installed: 2.3.3]
│   ├── numpy [required: >=1.26.0, installed: 2.5.3]
│   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0]
│   │   └── six [required: >=1.5, installed: 1.17.0]
│   ├── pytz [required: >=2020.1, installed: 2026.6]
│   └── tzdata [required: >=2022.7, installed: 2026.4]
├── scipy [required: >=0.16.1, installed: 1.18.1]
│   └── numpy [required: >=2.0.0,<2.8, installed: 2.5.3]
├── statsmodels [required: >=0.6.1, installed: 0.15.0]
│   ├── formulaic [required: >=1.1.0, installed: 1.2.2]
│   │   ├── interface_meta [required: >=1.2.0, installed: 1.3.0]
│   │   ├── narwhals [required: >=1.17, installed: 2.26.0]
│   │   ├── numpy [required: >=1.20.0, installed: 2.5.3]
│   │   ├── pandas [required: >=1.3, installed: 2.3.3] (*)
│   │   ├── scipy [required: >=1.6, installed: 1.18.1] (*)
│   │   ├── typing_extensions [required: >=4.2.0, installed: 4.16.0]
│   │   └── wrapt [required: >=1.17.0rc1, installed: 2.5.0]
│   ├── numpy [required: >=1.23.5,<3, installed: 2.5.3]
│   ├── packaging [required: >=21.3, installed: 26.4]
│   ├── pandas [required: >=1.4,!=2.1.0, installed: 2.3.3] (*)
│   ├── patsy [required: >=0.5.6, installed: 1.0.3]
│   │   ├── numpy [required: >=1.4, installed: 2.5.3]
│   │   └── packaging [required: Any, installed: 26.4]
│   └── scipy [required: >=1.8,!=1.9.2, installed: 1.18.1] (*)
└── tqdm [required: >=4.15.0, installed: 4.70.1]
qgrid==1.3.1
├── ipywidgets [required: >=7.0.0, installed: 8.1.9]
│   ├── comm [required: >=0.1.3, installed: 0.2.3]
│   ├── ipython [required: >=6.1.0, installed: 9.17.1]
│   │   ├── ipython_pygments_lexers [required: >=1.0.0, installed: 1.1.1]
│   │   │   └── Pygments [required: Any, installed: 2.21.0]
│   │   ├── jedi [required: >=0.18.2, installed: 0.20.0]
│   │   │   └── parso [required: >=0.8.6,<0.9.0, installed: 0.8.7]
│   │   ├── matplotlib-inline [required: >=0.1.6, installed: 0.2.2]
│   │   │   └── traitlets [required: Any, installed: 5.16.1]
│   │   ├── pexpect [required: >4.6, installed: 4.9.0]
│   │   │   └── ptyprocess [required: >=0.5, installed: 0.7.0]
│   │   ├── prompt_toolkit [required: >=3.0.41,<3.1.0, installed: 3.0.53]
│   │   │   └── wcwidth [required: >=0.1.4, installed: 0.9.1]
│   │   ├── psutil [required: >=7, installed: 7.2.2]
│   │   ├── Pygments [required: >=2.14.0, installed: 2.21.0]
│   │   ├── stack_data [required: >=0.6.0, installed: 0.6.3]
│   │   │   ├── asttokens [required: >=2.1.0, installed: 3.0.2]
│   │   │   ├── executing [required: >=1.2.0, installed: 2.2.1]
│   │   │   └── pure_eval [required: Any, installed: 0.2.4]
│   │   └── traitlets [required: >=5.13.0, installed: 5.16.1]
│   ├── jupyterlab_widgets [required: ~=3.0.17, installed: 3.0.17]
│   ├── traitlets [required: >=4.3.1, installed: 5.16.1]
│   └── widgetsnbextension [required: ~=4.0.16, installed: 4.0.16]
├── notebook [required: >=4.0.0, installed: 7.6.3]
│   ├── jupyter_builder [required: >=1.0.2,<2, installed: 1.2.3]
│   │   ├── jupyter_core [required: Any, installed: 5.9.1]
│   │   │   ├── platformdirs [required: >=2.5, installed: 4.12.0]
│   │   │   └── traitlets [required: >=5.3, installed: 5.16.1]
│   │   └── traitlets [required: Any, installed: 5.16.1]
│   ├── jupyter_server [required: >=2.19.0,<3, installed: 2.21.1]
│   │   ├── anyio [required: >=3.1.0, installed: 4.15.1]
│   │   │   ├── idna [required: >=2.8, installed: 3.20]
│   │   │   └── typing_extensions [required: >=4.16.0, installed: 4.16.0]
│   │   ├── argon2-cffi [required: >=21.1, installed: 25.1.0]
│   │   │   └── argon2-cffi-bindings [required: Any, installed: 26.1.0]
│   │   │       └── cffi [required: >=1.0.1, installed: 2.1.1]
│   │   │           └── pycparser [required: Any, installed: 3.0]
│   │   ├── Jinja2 [required: >=3.0.3, installed: 3.1.6]
│   │   │   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
│   │   ├── jupyter_client [required: >=7.4.4, installed: 8.10.0]
│   │   │   ├── jupyter_core [required: >=5.1, installed: 5.9.1] (*)
│   │   │   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0]
│   │   │   │   └── six [required: >=1.5, installed: 1.17.0]
│   │   │   ├── pyzmq [required: >=25.0, installed: 27.2.0]
│   │   │   ├── tornado [required: >=6.4.1, installed: 6.5.10]
│   │   │   ├── traitlets [required: >=5.3, installed: 5.16.1]
│   │   │   └── typing_extensions [required: >=4.13.0, installed: 4.16.0]
│   │   ├── jupyter_core [required: >=4.12,!=5.0.*, installed: 5.9.1] (*)
│   │   ├── jupyter-events [required: >=0.11.0, installed: 0.12.1]
│   │   │   ├── jsonschema [required: >=4.18.0, installed: 4.26.0]
│   │   │   │   ├── attrs [required: >=22.2.0, installed: 26.1.0]
│   │   │   │   ├── fqdn [required: Any, installed: 1.5.1, extra: format-nongpl]
│   │   │   │   ├── idna [required: Any, installed: 3.20, extra: format-nongpl]
│   │   │   │   ├── isoduration [required: Any, installed: 20.11.0, extra: format-nongpl]
│   │   │   │   │   └── arrow [required: >=0.15.0, installed: 1.4.0]
│   │   │   │   │       ├── python-dateutil [required: >=2.7.0, installed: 2.9.0.post0] (*)
│   │   │   │   │       └── tzdata [required: Any, installed: 2026.4]
│   │   │   │   ├── jsonpointer [required: >1.13, installed: 3.1.1, extra: format-nongpl]
│   │   │   │   ├── jsonschema-specifications [required: >=2023.3.6, installed: 2025.9.1]
│   │   │   │   │   └── referencing [required: >=0.31.0, installed: 0.37.0]
│   │   │   │   │       ├── attrs [required: >=22.2.0, installed: 26.1.0]
│   │   │   │   │       └── rpds-py [required: >=0.7.0, installed: 2026.6.3]
│   │   │   │   ├── referencing [required: >=0.28.4, installed: 0.37.0] (*)
│   │   │   │   ├── rfc3339_validator [required: Any, installed: 0.1.4, extra: format-nongpl]
│   │   │   │   │   └── six [required: Any, installed: 1.17.0]
│   │   │   │   ├── rfc3986-validator [required: >0.1.0, installed: 0.1.1, extra: format-nongpl]
│   │   │   │   ├── rfc3987-syntax [required: >=1.1.0, installed: 1.1.0, extra: format-nongpl]
│   │   │   │   │   └── lark [required: >=1.2.2, installed: 1.3.1]
│   │   │   │   ├── rpds-py [required: >=0.25.0, installed: 2026.6.3]
│   │   │   │   ├── uri-template [required: Any, installed: 1.3.0, extra: format-nongpl]
│   │   │   │   └── webcolors [required: >=24.6.0, installed: 25.10.0, extra: format-nongpl]
│   │   │   ├── packaging [required: Any, installed: 26.4]
│   │   │   ├── python-json-logger [required: >=2.0.4, installed: 4.2.0]
│   │   │   ├── PyYAML [required: >=5.3, installed: 6.0.3]
│   │   │   ├── referencing [required: Any, installed: 0.37.0] (*)
│   │   │   ├── rfc3339_validator [required: Any, installed: 0.1.4] (*)
│   │   │   ├── rfc3986-validator [required: >=0.1.1, installed: 0.1.1]
│   │   │   └── traitlets [required: >=5.3, installed: 5.16.1]
│   │   ├── jupyter_server_terminals [required: >=0.4.4, installed: 0.5.4]
│   │   │   └── terminado [required: >=0.8.3, installed: 0.18.1]
│   │   │       ├── ptyprocess [required: Any, installed: 0.7.0]
│   │   │       └── tornado [required: >=6.1.0, installed: 6.5.10]
│   │   ├── nbconvert [required: >=6.4.4, installed: 7.17.1]
│   │   │   ├── beautifulsoup4 [required: Any, installed: 4.15.0]
│   │   │   │   ├── soupsieve [required: >=1.6.1, installed: 2.10]
│   │   │   │   └── typing_extensions [required: >=4.0.0, installed: 4.16.0]
│   │   │   ├── bleach [required: !=5.0.0, installed: 6.4.0]
│   │   │   │   ├── tinycss2 [required: >=1.1.0, installed: 1.4.0, extra: css]
│   │   │   │   │   └── webencodings [required: >=0.4, installed: 0.5.1]
│   │   │   │   └── webencodings [required: Any, installed: 0.5.1]
│   │   │   ├── defusedxml [required: Any, installed: 0.7.1]
│   │   │   ├── Jinja2 [required: >=3.0, installed: 3.1.6] (*)
│   │   │   ├── jupyter_core [required: >=4.7, installed: 5.9.1] (*)
│   │   │   ├── jupyterlab_pygments [required: Any, installed: 0.3.0]
│   │   │   ├── MarkupSafe [required: >=2.0, installed: 3.0.3]
│   │   │   ├── mistune [required: >=2.0.3,<4, installed: 3.3.4]
│   │   │   ├── nbclient [required: >=0.5.0, installed: 0.11.0]
│   │   │   │   ├── jupyter_client [required: >=7.0.0, installed: 8.10.0] (*)
│   │   │   │   ├── jupyter_core [required: >=5.4.0, installed: 5.9.1] (*)
│   │   │   │   ├── nbformat [required: >=5.2.0, installed: 5.11.1]
│   │   │   │   │   ├── fastjsonschema [required: >=2.15, installed: 2.22.2]
│   │   │   │   │   ├── jsonschema [required: >=2.6, installed: 4.26.0] (*)
│   │   │   │   │   ├── jupyter_core [required: >=4.12,!=5.0.*, installed: 5.9.1] (*)
│   │   │   │   │   └── traitlets [required: >=5.1, installed: 5.16.1]
│   │   │   │   └── traitlets [required: >=5.13, installed: 5.16.1]
│   │   │   ├── nbformat [required: >=5.7, installed: 5.11.1] (*)
│   │   │   ├── packaging [required: Any, installed: 26.4]
│   │   │   ├── pandocfilters [required: >=1.4.1, installed: 1.5.0]
│   │   │   ├── Pygments [required: >=2.4.1, installed: 2.21.0]
│   │   │   └── traitlets [required: >=5.1, installed: 5.16.1]
│   │   ├── nbformat [required: >=5.3.0, installed: 5.11.1] (*)
│   │   ├── packaging [required: >=22.0, installed: 26.4]
│   │   ├── prometheus_client [required: >=0.9, installed: 0.26.0]
│   │   ├── pyzmq [required: >=24, installed: 27.2.0]
│   │   ├── Send2Trash [required: >=1.8.2, installed: 2.1.0]
│   │   ├── terminado [required: >=0.8.3, installed: 0.18.1] (*)
│   │   ├── tornado [required: >=6.2.0, installed: 6.5.10]
│   │   ├── traitlets [required: >=5.6.0, installed: 5.16.1]
│   │   └── websocket-client [required: >=1.7, installed: 1.9.2]
│   ├── jupyterlab [required: >=4.6.4,<4.7, installed: 4.6.4]
│   │   ├── async-lru [required: >=1.0.0, installed: 2.3.0]
│   │   ├── httpx [required: >=0.25.0,<1, installed: 0.28.1]
│   │   │   ├── anyio [required: Any, installed: 4.15.1] (*)
│   │   │   ├── certifi [required: Any, installed: 2026.7.22]
│   │   │   ├── httpcore [required: ==1.*, installed: 1.0.9]
│   │   │   │   ├── certifi [required: Any, installed: 2026.7.22]
│   │   │   │   └── h11 [required: >=0.16, installed: 0.16.0]
│   │   │   └── idna [required: Any, installed: 3.20]
│   │   ├── ipykernel [required: >=6.5.0,!=6.30.0, installed: 7.3.0]
│   │   │   ├── comm [required: >=0.1.1, installed: 0.2.3]
│   │   │   ├── debugpy [required: >=1.6.5, installed: 1.8.22]
│   │   │   ├── ipython [required: >=7.23.1, installed: 9.17.1] (*)
│   │   │   ├── jupyter_client [required: >=8.9.0, installed: 8.10.0] (*)
│   │   │   ├── jupyter_core [required: >=5.1,!=6.0.*, installed: 5.9.1] (*)
│   │   │   ├── matplotlib-inline [required: >=0.1, installed: 0.2.2] (*)
│   │   │   ├── nest-asyncio2 [required: >=1.7.0, installed: 1.7.3]
│   │   │   ├── packaging [required: >=22, installed: 26.4]
│   │   │   ├── psutil [required: >=5.7, installed: 7.2.2]
│   │   │   ├── pyzmq [required: >=25, installed: 27.2.0]
│   │   │   ├── tornado [required: >=6.4.1, installed: 6.5.10]
│   │   │   └── traitlets [required: >=5.4.0, installed: 5.16.1]
│   │   ├── Jinja2 [required: >=3.0.3, installed: 3.1.6] (*)
│   │   ├── jupyter_builder [required: >=1.0.2, installed: 1.2.3] (*)
│   │   ├── jupyter_core [required: Any, installed: 5.9.1] (*)
│   │   ├── jupyter-lsp [required: >=2.0.0, installed: 2.3.1]
│   │   │   └── jupyter_server [required: >=1.1.2, installed: 2.21.1] (*)
│   │   ├── jupyter_server [required: >=2.19.0,<3, installed: 2.21.1] (*)
│   │   ├── jupyterlab_server [required: >=2.28.0,<3, installed: 2.28.1]
│   │   │   ├── babel [required: >=2.10, installed: 2.18.0]
│   │   │   ├── Jinja2 [required: >=3.0.3, installed: 3.1.6] (*)
│   │   │   ├── json5 [required: >=0.9.0, installed: 0.15.0]
│   │   │   ├── jsonschema [required: >=4.18.0, installed: 4.26.0] (*)
│   │   │   ├── jupyter_server [required: >=1.21,<3, installed: 2.21.1] (*)
│   │   │   ├── packaging [required: >=21.3, installed: 26.4]
│   │   │   └── requests [required: >=2.31, installed: 2.34.2]
│   │   │       ├── certifi [required: >=2023.5.7, installed: 2026.7.22]
│   │   │       ├── charset-normalizer [required: >=2,<4, installed: 3.5.1]
│   │   │       ├── idna [required: >=2.5,<4, installed: 3.20]
│   │   │       └── urllib3 [required: >=1.26,<3, installed: 2.8.0]
│   │   ├── notebook_shim [required: >=0.2, installed: 0.2.4]
│   │   │   └── jupyter_server [required: >=1.8,<3, installed: 2.21.1] (*)
│   │   ├── packaging [required: >=23.2, installed: 26.4]
│   │   ├── tornado [required: >=6.2.0, installed: 6.5.10]
│   │   └── traitlets [required: Any, installed: 5.16.1]
│   ├── jupyterlab_server [required: >=2.28.0,<3, installed: 2.28.1] (*)
│   ├── notebook_shim [required: >=0.2,<0.3, installed: 0.2.4] (*)
│   └── tornado [required: >=6.2.0, installed: 6.5.10]
└── pandas [required: >=0.18.0, installed: 2.3.3]
    ├── numpy [required: >=1.26.0, installed: 2.5.3]
    ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0] (*)
    ├── pytz [required: >=2020.1, installed: 2026.6]
    └── tzdata [required: >=2022.7, installed: 2026.4]
QScintilla==2.14.1
├── PyQt5 [required: >=5.15.4, installed: 5.15.11]
│   └── PyQt5_sip [required: >=12.15,<13, installed: 12.17.0]
└── PyQt5_sip [required: >=12.11,<13, installed: 12.17.0]
rasterio==1.4.4
├── affine [required: Any, installed: 3.0.1]
│   └── attrs [required: >=21.3.0, installed: 26.1.0]
├── attrs [required: Any, installed: 26.1.0]
├── certifi [required: Any, installed: 2026.7.22]
├── click [required: >=4.0,!=8.2.*, installed: 8.5.0]
├── click-plugins [required: Any, installed: 1.1.1.2]
│   └── click [required: >=4.0, installed: 8.5.0]
├── cligj [required: >=0.5, installed: 0.7.2]
│   └── click [required: >=4.0, installed: 8.5.0]
├── numpy [required: >=1.24, installed: 2.5.3]
└── pyparsing [required: Any, installed: 3.3.3]
regions==0.13
├── astropy [required: >=7.0, installed: 8.0.3]
│   ├── astropy-iers-data [required: >=0.2026.10.19.0.52.1, installed: 0.2026.12.14.0.39.43]
│   ├── numpy [required: >=2.0, installed: 2.5.3]
│   ├── packaging [required: >=25.0, installed: 26.4]
│   ├── pyerfa [required: >=2.0.1.3, installed: 2.0.1.5]
│   │   └── numpy [required: >=1.19.3, installed: 2.5.3]
│   └── PyYAML [required: >=6.0.0, installed: 6.0.3]
└── numpy [required: >=2.0, installed: 2.5.3]
ruamel.yaml.clib==0.2.15
s3fs==2026.9.0
├── aiobotocore [required: >=2.19.0,<4.0.0, installed: 3.10.0]
│   ├── aiohttp [required: >=3.14.0,<4.0.0, installed: 3.14.3]
│   │   ├── aiohappyeyeballs [required: >=2.5.0, installed: 2.7.1]
│   │   ├── aiosignal [required: >=1.4.0, installed: 1.4.0]
│   │   │   └── frozenlist [required: >=1.1.0, installed: 1.8.0]
│   │   ├── attrs [required: >=17.3.0, installed: 26.1.0]
│   │   ├── frozenlist [required: >=1.1.1, installed: 1.8.0]
│   │   ├── multidict [required: >=4.5,<7.0, installed: 6.7.1]
│   │   ├── propcache [required: >=0.2.0, installed: 0.5.2]
│   │   └── yarl [required: >=1.17.0,<2.0, installed: 1.24.5]
│   │       ├── idna [required: >=2.0, installed: 3.20]
│   │       ├── multidict [required: >=4.0, installed: 6.7.1]
│   │       └── propcache [required: >=0.2.1, installed: 0.5.2]
│   ├── aioitertools [required: >=0.5.1,<1.0.0, installed: 0.13.0]
│   ├── botocore [required: >=1.43.115,<1.43.118, installed: 1.43.117]
│   │   ├── jmespath [required: >=0.7.1,<2.0.0, installed: 1.1.0]
│   │   ├── python-dateutil [required: >=2.1,<3.0.0, installed: 2.9.0.post0]
│   │   │   └── six [required: >=1.5, installed: 1.17.0]
│   │   └── urllib3 [required: >=1.25.4,!=2.2.0,<3, installed: 2.8.0]
│   ├── jmespath [required: >=0.7.1,<2.0.0, installed: 1.1.0]
│   ├── multidict [required: >=6.0.0,<8.0.0, installed: 6.7.1]
│   ├── python-dateutil [required: >=2.1,<3.0.0, installed: 2.9.0.post0] (*)
│   └── wrapt [required: >=1.10.10,<3.0.0, installed: 2.5.0]
├── aiohttp [required: >=3.9.0,!=4.0.0a0,!=4.0.0a1, installed: 3.14.3] (*)
└── fsspec [required: >=2026.9.0,<2026.9.1, installed: 2026.9.0]
seaborn==0.13.2
├── matplotlib [required: >=3.4,!=3.6.1, installed: 3.10.9]
│   ├── contourpy [required: >=1.0.1, installed: 1.4.0]
│   │   └── numpy [required: >=2.0, installed: 2.5.3]
│   ├── cycler [required: >=0.10, installed: 0.12.1]
│   ├── fonttools [required: >=4.22.0, installed: 4.66.0]
│   ├── kiwisolver [required: >=1.3.1, installed: 1.5.1]
│   ├── numpy [required: >=1.23, installed: 2.5.3]
│   ├── packaging [required: >=20.0, installed: 26.4]
│   ├── pillow [required: >=8, installed: 12.3.0]
│   ├── pyparsing [required: >=3, installed: 3.3.3]
│   └── python-dateutil [required: >=2.7, installed: 2.9.0.post0]
│       └── six [required: >=1.5, installed: 1.17.0]
├── numpy [required: >=1.20,!=1.24.0, installed: 2.5.3]
└── pandas [required: >=1.2, installed: 2.3.3]
    ├── numpy [required: >=1.26.0, installed: 2.5.3]
    ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0] (*)
    ├── pytz [required: >=2020.1, installed: 2026.6]
    └── tzdata [required: >=2022.7, installed: 2026.4]
selenium==4.51.0
├── certifi [required: >=2026.2.25, installed: 2026.7.22]
├── trio [required: >=0.31.0,<1.0, installed: 0.35.0]
│   ├── attrs [required: >=23.2.0, installed: 26.1.0]
│   ├── idna [required: Any, installed: 3.20]
│   ├── outcome [required: Any, installed: 1.3.0.post0]
│   │   └── attrs [required: >=19.2.0, installed: 26.1.0]
│   ├── sniffio [required: >=1.3.0, installed: 1.3.1]
│   └── sortedcontainers [required: Any, installed: 2.4.0]
├── trio-websocket [required: >=0.12.2,<1.0, installed: 0.12.2]
│   ├── outcome [required: >=1.2.0, installed: 1.3.0.post0] (*)
│   ├── trio [required: >=0.11, installed: 0.35.0] (*)
│   └── wsproto [required: >=0.14, installed: 1.3.2]
│       └── h11 [required: >=0.16.0,<1, installed: 0.16.0]
├── typing_extensions [required: >=4.15.0,<5.0, installed: 4.16.0]
├── urllib3 [required: >=2.6.3,<3.0, installed: 2.8.0]
│   └── PySocks [required: >=1.5.6,!=1.5.7,<2.0, installed: 1.7.1, extra: socks]
└── websocket-client [required: >=1.8.0,<2.0, installed: 1.9.2]
setuptools-scm==10.3.4
├── packaging [required: >=20, installed: 26.4]
├── setuptools [required: Any, installed: 84.0.0]
└── vcs-versioning [required: >=2.5.0.dev0,<3, installed: 2.6.0]
    └── packaging [required: >=26.2, installed: 26.4]
shapely==2.2.0
└── numpy [required: >=1.26, installed: 2.5.3]
sip==6.10.0
├── packaging [required: Any, installed: 26.4]
└── setuptools [required: >=69.5, installed: 84.0.0]
snuggs==1.4.7
├── numpy [required: Any, installed: 2.5.3]
└── pyparsing [required: >=2.1.6, installed: 3.3.3]
spacy==3.8.21
├── catalogue [required: >=2.0.6,<2.1.0, installed: 2.0.10]
├── click [required: >=8.2.1,<9.0.0, installed: 8.5.0]
├── confection [required: >=1.3.4,<2.0.0, installed: 1.3.4]
├── cymem [required: >=2.0.2,<2.1.0, installed: 2.0.16]
├── Jinja2 [required: Any, installed: 3.1.6]
│   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
├── murmurhash [required: >=0.28.0,<1.1.0, installed: 1.0.16]
├── numpy [required: >=1.19.0, installed: 2.5.3]
├── packaging [required: >=20.0, installed: 26.4]
├── preshed [required: >=3.0.2,!=3.0.14,<3.1.0, installed: 3.0.16]
│   ├── cymem [required: >=2.0.2,<2.1.0, installed: 2.0.16]
│   └── murmurhash [required: >=0.28.0,<1.1.0, installed: 1.0.16]
├── pydantic [required: >=2.0.0,<3.0.0, installed: 2.13.5]
│   ├── annotated-types [required: >=0.6.0, installed: 0.8.0]
│   ├── pydantic_core [required: ==2.46.5, installed: 2.46.5]
│   │   └── typing_extensions [required: >=4.14.1, installed: 4.16.0]
│   ├── typing_extensions [required: >=4.14.1, installed: 4.16.0]
│   └── typing-inspection [required: >=0.4.2, installed: 0.4.4]
│       └── typing_extensions [required: >=4.15.0, installed: 4.16.0]
├── requests [required: >=2.13.0,<3.0.0, installed: 2.34.2]
│   ├── certifi [required: >=2023.5.7, installed: 2026.7.22]
│   ├── charset-normalizer [required: >=2,<4, installed: 3.5.1]
│   ├── idna [required: >=2.5,<4, installed: 3.20]
│   └── urllib3 [required: >=1.26,<3, installed: 2.8.0]
├── setuptools [required: Any, installed: 84.0.0]
├── spacy-legacy [required: >=3.0.11,<3.1.0, installed: 3.0.12]
├── spacy-loggers [required: >=1.0.0,<2.0.0, installed: 1.0.5]
├── srsly [required: >=2.5.3,<3.0.0, installed: 2.5.5]
│   ├── catalogue [required: >=2.0.3,<2.1.0, installed: 2.0.10]
│   ├── cloudpickle [required: >=2.2.0, installed: 3.1.2]
│   ├── msgpack [required: >=1.1, installed: 1.2.2]
│   ├── ruamel.yaml [required: >=0.18.16, installed: 0.19.1]
│   └── ujson [required: >=1.35, installed: 6.1.0]
├── thinc [required: >=8.3.12,!=9.*,<10.1.0, installed: 10.0.0]
│   ├── blis [required: >=1.3.0,<1.4.0, installed: 1.3.3]
│   │   └── numpy [required: >=1.19.0,<3.0.0, installed: 2.5.3]
│   ├── catalogue [required: >=2.0.4,<2.1.0, installed: 2.0.10]
│   ├── confection [required: >=1.3.2,<2.0.0, installed: 1.3.4]
│   ├── cymem [required: >=2.0.2,<2.1.0, installed: 2.0.16]
│   ├── murmurhash [required: >=1.0.2,<1.1.0, installed: 1.0.16]
│   ├── numpy [required: >=1.21.0,<3.0.0, installed: 2.5.3]
│   ├── packaging [required: >=20.0, installed: 26.4]
│   ├── preshed [required: >=3.0.2,<3.1.0, installed: 3.0.16] (*)
│   ├── pydantic [required: >=2.0.0,<3.0.0, installed: 2.13.5] (*)
│   ├── setuptools [required: Any, installed: 84.0.0]
│   ├── srsly [required: >=2.4.0,<3.1.0, installed: 2.5.5] (*)
│   └── wasabi [required: >=0.8.1,<1.2.0, installed: 1.1.3]
├── tqdm [required: >=4.38.0,<5.0.0, installed: 4.70.1]
├── typer [required: >=0.3.0,<1.0.0, installed: 0.29.3]
│   ├── annotated-doc [required: >=0.0.2, installed: 0.0.7]
│   ├── pydantic [required: >=2.5.3, installed: 2.13.5] (*)
│   ├── rich [required: >=13.8.0, installed: 15.0.0]
│   │   ├── markdown-it-py [required: >=2.2.0, installed: 4.3.0]
│   │   │   └── mdurl [required: ~=0.1, installed: 0.1.2]
│   │   └── Pygments [required: >=2.13.0,<3.0.0, installed: 2.21.0]
│   └── shellingham [required: >=1.3.0, installed: 1.5.4]
├── wasabi [required: >=0.9.1,<1.2.0, installed: 1.1.3]
└── weasel [required: >=1.0.1,<2.0.0, installed: 1.1.0]
    ├── click [required: >=8.0.0,<9.0.0, installed: 8.5.0]
    ├── cloudpathlib [required: >=0.7.0, installed: 0.26.0]
    ├── confection [required: >=1.3.4,<2.0.0, installed: 1.3.4]
    ├── httpx2 [required: >=2.1.0, installed: 2.18.1]
    │   ├── anyio [required: >=4.10, installed: 4.15.1]
    │   │   ├── idna [required: >=2.8, installed: 3.20]
    │   │   └── typing_extensions [required: >=4.16.0, installed: 4.16.0]
    │   ├── httpcore2 [required: ==2.18.1, installed: 2.18.1]
    │   │   ├── h11 [required: >=0.16, installed: 0.16.0]
    │   │   └── truststore [required: >=0.10, installed: 0.10.4]
    │   ├── idna [required: >=3.18, installed: 3.20]
    │   └── truststore [required: >=0.10, installed: 0.10.4]
    ├── packaging [required: >=20.0, installed: 26.4]
    ├── pydantic [required: >=2.0.0, installed: 2.13.5] (*)
    ├── smart_open [required: >=5.2.1, installed: 10.0.4]
    │   ├── requests [required: Any, installed: 2.34.2, extra: http] (*)
    │   └── wrapt [required: Any, installed: 2.5.0]
    ├── srsly [required: >=2.4.3, installed: 2.5.5] (*)
    ├── typer [required: >=0.3.0, installed: 0.29.3] (*)
    └── wasabi [required: >=0.9.1, installed: 1.1.3]
tables==3.11.1
├── numexpr [required: >=2.6.2, installed: 2.14.2]
│   └── numpy [required: >=1.26.0, installed: 2.5.3]
├── numpy [required: >=1.20.0, installed: 2.5.3]
├── packaging [required: Any, installed: 26.4]
└── py-cpuinfo [required: Any, installed: 9.0.0]
tellurium==2.2.13.1
├── antimony [required: >=3.1.0, installed: 3.3.0]
├── appdirs [required: >=1.4.3, installed: 1.4.4]
├── ipykernel [required: >=4.6.1, installed: 7.3.0]
│   ├── comm [required: >=0.1.1, installed: 0.2.3]
│   ├── debugpy [required: >=1.6.5, installed: 1.8.22]
│   ├── ipython [required: >=7.23.1, installed: 9.17.1]
│   │   ├── ipython_pygments_lexers [required: >=1.0.0, installed: 1.1.1]
│   │   │   └── Pygments [required: Any, installed: 2.21.0]
│   │   ├── jedi [required: >=0.18.2, installed: 0.20.0]
│   │   │   └── parso [required: >=0.8.6,<0.9.0, installed: 0.8.7]
│   │   ├── matplotlib-inline [required: >=0.1.6, installed: 0.2.2]
│   │   │   └── traitlets [required: Any, installed: 5.16.1]
│   │   ├── pexpect [required: >4.6, installed: 4.9.0]
│   │   │   └── ptyprocess [required: >=0.5, installed: 0.7.0]
│   │   ├── prompt_toolkit [required: >=3.0.41,<3.1.0, installed: 3.0.53]
│   │   │   └── wcwidth [required: >=0.1.4, installed: 0.9.1]
│   │   ├── psutil [required: >=7, installed: 7.2.2]
│   │   ├── Pygments [required: >=2.14.0, installed: 2.21.0]
│   │   ├── stack_data [required: >=0.6.0, installed: 0.6.3]
│   │   │   ├── asttokens [required: >=2.1.0, installed: 3.0.2]
│   │   │   ├── executing [required: >=1.2.0, installed: 2.2.1]
│   │   │   └── pure_eval [required: Any, installed: 0.2.4]
│   │   └── traitlets [required: >=5.13.0, installed: 5.16.1]
│   ├── jupyter_client [required: >=8.9.0, installed: 8.10.0]
│   │   ├── jupyter_core [required: >=5.1, installed: 5.9.1]
│   │   │   ├── platformdirs [required: >=2.5, installed: 4.12.0]
│   │   │   └── traitlets [required: >=5.3, installed: 5.16.1]
│   │   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0]
│   │   │   └── six [required: >=1.5, installed: 1.17.0]
│   │   ├── pyzmq [required: >=25.0, installed: 27.2.0]
│   │   ├── tornado [required: >=6.4.1, installed: 6.5.10]
│   │   ├── traitlets [required: >=5.3, installed: 5.16.1]
│   │   └── typing_extensions [required: >=4.13.0, installed: 4.16.0]
│   ├── jupyter_core [required: >=5.1,!=6.0.*, installed: 5.9.1] (*)
│   ├── matplotlib-inline [required: >=0.1, installed: 0.2.2] (*)
│   ├── nest-asyncio2 [required: >=1.7.0, installed: 1.7.3]
│   ├── packaging [required: >=22, installed: 26.4]
│   ├── psutil [required: >=5.7, installed: 7.2.2]
│   ├── pyzmq [required: >=25, installed: 27.2.0]
│   ├── tornado [required: >=6.4.1, installed: 6.5.10]
│   └── traitlets [required: >=5.4.0, installed: 5.16.1]
├── ipython [required: Any, installed: 9.17.1] (*)
├── Jinja2 [required: >=3.0.0, installed: 3.1.6]
│   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
├── jupyter_client [required: >=5.1.0, installed: 8.10.0] (*)
├── jupyter_core [required: >=4.3.0, installed: 5.9.1] (*)
├── libroadrunner [required: >=2.8, installed: 2.12.0]
│   └── numpy [required: >=1.21.3, installed: 2.5.3]
├── matplotlib [required: >=2.0.2, installed: 3.10.9]
│   ├── contourpy [required: >=1.0.1, installed: 1.4.0]
│   │   └── numpy [required: >=2.0, installed: 2.5.3]
│   ├── cycler [required: >=0.10, installed: 0.12.1]
│   ├── fonttools [required: >=4.22.0, installed: 4.66.0]
│   ├── kiwisolver [required: >=1.3.1, installed: 1.5.1]
│   ├── numpy [required: >=1.23, installed: 2.5.3]
│   ├── packaging [required: >=20.0, installed: 26.4]
│   ├── pillow [required: >=8, installed: 12.3.0]
│   ├── pyparsing [required: >=3, installed: 3.3.3]
│   └── python-dateutil [required: >=2.7, installed: 2.9.0.post0] (*)
├── numpy [required: >=1.23, installed: 2.5.3]
├── pandas [required: >=2.0, installed: 2.3.3]
│   ├── numpy [required: >=1.26.0, installed: 2.5.3]
│   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0] (*)
│   ├── pytz [required: >=2020.1, installed: 2026.6]
│   └── tzdata [required: >=2022.7, installed: 2026.4]
├── phrasedml [required: >=1.0.9, installed: 1.3.0]
├── plotly [required: >=2.0.12, installed: 7.2.0]
│   ├── narwhals [required: >=1.15.1, installed: 2.26.0]
│   └── packaging [required: Any, installed: 26.4]
├── pytest [required: Any, installed: 9.2.0]
│   ├── iniconfig [required: >=2, installed: 2.3.1]
│   ├── packaging [required: >=24, installed: 26.4]
│   ├── pluggy [required: >=1.6,<2, installed: 1.6.0]
│   └── Pygments [required: >=2.15, installed: 2.21.0]
├── python-libcombine [required: >=0.2.2, installed: 0.2.20]
├── python-libnuml [required: >=1.0.0, installed: 1.1.8]
├── python-libsbml [required: >=5.20, installed: 5.22.0]
├── python-libsedml [required: >=2.0.17, installed: 2.0.34]
├── requests [required: Any, installed: 2.34.2]
│   ├── certifi [required: >=2023.5.7, installed: 2026.7.22]
│   ├── charset-normalizer [required: >=2,<4, installed: 3.5.1]
│   ├── idna [required: >=2.5,<4, installed: 3.20]
│   └── urllib3 [required: >=1.26,<3, installed: 2.8.0]
└── scipy [required: >=1.5.1, installed: 1.18.1]
    └── numpy [required: >=2.0.0,<2.8, installed: 2.5.3]
textblob==0.20.1
└── nltk [required: >=3.9, installed: 3.10.4]
    ├── click [required: Any, installed: 8.5.0]
    ├── defusedxml [required: Any, installed: 0.7.1]
    ├── joblib [required: Any, installed: 1.6.0]
    │   └── cloudpickle [required: >=3.0, installed: 3.1.2]
    ├── regex [required: >=2021.8.3, installed: 2026.12.10]
    └── tqdm [required: Any, installed: 4.70.1]
toml==0.10.2
torchaudio==2.11.1+cpu
└── torch [required: >=2.11, installed: 2.15.0+cpu]
    ├── filelock [required: Any, installed: 4.6.1]
    ├── fsspec [required: >=0.8.5, installed: 2026.9.0]
    ├── Jinja2 [required: Any, installed: 3.1.6]
    │   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
    ├── networkx [required: >=2.5.1, installed: 3.7]
    ├── setuptools [required: >=77.0.3, installed: 84.0.0]
    ├── sympy [required: >=1.13.3, installed: 1.14.0]
    │   └── mpmath [required: >=1.1.0,<1.5, installed: 1.4.1]
    └── typing_extensions [required: >=4.13.0, installed: 4.16.0]
torchvision==0.29.2+cpu
├── numpy [required: Any, installed: 2.5.3]
├── pillow [required: >=5.3.0,!=8.3.*, installed: 12.3.0]
└── torch [required: >=2.14.0, installed: 2.15.0+cpu]
    ├── filelock [required: Any, installed: 4.6.1]
    ├── fsspec [required: >=0.8.5, installed: 2026.9.0]
    ├── Jinja2 [required: Any, installed: 3.1.6]
    │   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
    ├── networkx [required: >=2.5.1, installed: 3.7]
    ├── setuptools [required: >=77.0.3, installed: 84.0.0]
    ├── sympy [required: >=1.13.3, installed: 1.14.0]
    │   └── mpmath [required: >=1.1.0,<1.5, installed: 1.4.1]
    └── typing_extensions [required: >=4.13.0, installed: 4.16.0]
typer-slim==0.24.0
└── typer [required: >=0.24.0, installed: 0.29.3]
    ├── annotated-doc [required: >=0.0.2, installed: 0.0.7]
    ├── pydantic [required: >=2.5.3, installed: 2.13.5]
    │   ├── annotated-types [required: >=0.6.0, installed: 0.8.0]
    │   ├── pydantic_core [required: ==2.46.5, installed: 2.46.5]
    │   │   └── typing_extensions [required: >=4.14.1, installed: 4.16.0]
    │   ├── typing_extensions [required: >=4.14.1, installed: 4.16.0]
    │   └── typing-inspection [required: >=0.4.2, installed: 0.4.4]
    │       └── typing_extensions [required: >=4.15.0, installed: 4.16.0]
    ├── rich [required: >=13.8.0, installed: 15.0.0]
    │   ├── markdown-it-py [required: >=2.2.0, installed: 4.3.0]
    │   │   └── mdurl [required: ~=0.1, installed: 0.1.2]
    │   └── Pygments [required: >=2.13.0,<3.0.0, installed: 2.21.0]
    └── shellingham [required: >=1.3.0, installed: 1.5.4]
typing_utils==0.1.0
uncompresspy==0.4.1
Unidecode==1.4.0
xlrd==2.0.2
```

### Conda packages
via `conda-tree -n base deptree --exclude conda-tree --small`

```
libmsgpack-c==6.1.0
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ libstdcxx 16.2.0 [required: >=14]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  └─ libgcc 16.2.0 [required: 16.2.0, ha9f2e26_7]
  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     └─ _openmp_mutex 4.5 [required: >=4.5]
  │        ├─ __glibc [required: >=2.17,<3.0.a0]
  │        └─ libgomp 16.2.0 [required: >=7.5.0]
  │           └─ __glibc [required: >=2.17,<3.0.a0]
  └─ libgcc 16.2.0 [required: >=14]
     └─ dependencies of libgcc displayed above
gatspy==0.3
  ├─ numpy 2.5.3 [required: any]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ liblapack 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  └─ libblas 3.11.0 [required: 3.11.0, 11_h4a7cf45_openblas]
  │  │     └─ libopenblas 0.3.34 [required: >=0.3.34,<1.0a0]
  │  │        ├─ libgfortran5 16.2.0 [required: >=15.3.0]
  │  │        │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │        │  └─ libgcc 16.2.0 [required: >=16.2.0]
  │  │        │     └─ dependencies of libgcc displayed above
  │  │        ├─ libgfortran 16.2.0 [required: any]
  │  │        │  └─ libgfortran5 16.2.0 [required: 16.2.0, h6b99dfc_7]
  │  │        │     └─ dependencies of libgfortran5 displayed above
  │  │        ├─ libgcc 16.2.0 [required: >=15]
  │  │        │  └─ dependencies of libgcc displayed above
  │  │        └─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ libcblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  └─ libblas 3.11.0 [required: 3.11.0, 11_h4a7cf45_openblas]
  │  │     └─ dependencies of libblas displayed above
  │  └─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │     └─ dependencies of libblas displayed above
  ├─ python 3.13.15 [required: any]
  └─ scipy 1.18.1 [required: any]
     ├─ __glibc [required: >=2.17,<3.0.a0]
     ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
     │  └─ dependencies of libblas displayed above
     ├─ libcblas 3.11.0 [required: >=3.9.0,<4.0a0]
     │  └─ dependencies of libcblas displayed above
     ├─ libgcc 16.2.0 [required: >=15]
     │  └─ dependencies of libgcc displayed above
     ├─ libgfortran 16.2.0 [required: any]
     │  └─ dependencies of libgfortran displayed above
     ├─ libgfortran5 16.2.0 [required: >=15.3.0]
     │  └─ dependencies of libgfortran5 displayed above
     ├─ liblapack 3.11.0 [required: >=3.9.0,<4.0a0]
     │  └─ dependencies of liblapack displayed above
     ├─ libstdcxx 16.2.0 [required: >=15]
     │  └─ dependencies of libstdcxx displayed above
     ├─ numpy 2.5.3 [required: >=2.0.0]
     │  └─ dependencies of numpy displayed above
     ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
     └─ python_abi 3.13 [required: 3.13.*, *_cp313]
emcee==3.1.6
  ├─ numpy 2.5.3 [required: any]
  │  └─ dependencies of numpy displayed above
  └─ python 3.13.15 [required: >=3.9]
plotnine==0.15.9
  ├─ matplotlib-base 3.10.9 [required: >=3.8.0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ contourpy 1.4.0 [required: >=1.0.1]
  │  │  ├─ numpy 2.5.3 [required: >=2.0]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ cycler 0.12.1 [required: >=0.10]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ fonttools 4.66.0 [required: >=4.22.0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ brotli 1.2.0 [required: any]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ brotli-bin 1.2.0 [required: 1.2.0, h9908984_4]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libbrotlidec 1.2.0 [required: 1.2.0, ha411449_4]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libbrotlicommon 1.2.0 [required: 1.2.0, h39a168f_4]
  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libbrotlienc 1.2.0 [required: 1.2.0, h018ffa1_4]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libbrotlicommon 1.2.0 [required: 1.2.0, h39a168f_4]
  │  │  │  │  │  │  └─ dependencies of libbrotlicommon displayed above
  │  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  ├─ libbrotlidec 1.2.0 [required: 1.2.0, ha411449_4]
  │  │  │  │  └─ dependencies of libbrotlidec displayed above
  │  │  │  ├─ libbrotlienc 1.2.0 [required: 1.2.0, h018ffa1_4]
  │  │  │  │  └─ dependencies of libbrotlienc displayed above
  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │     └─ dependencies of libgcc displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ munkres 1.1.4 [required: any]
  │  │  │  └─ python 3.13.15 [required: >=3.9]
  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ freetype 2.14.3 [required: any]
  │  │  ├─ libfreetype 2.14.3 [required: 2.14.3, ha770c72_2]
  │  │  │  └─ libfreetype6 2.14.3 [required: >=2.14.3]
  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │     ├─ libpng 1.6.58 [required: >=1.6.58,<1.7.0a0]
  │  │  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │     │  │  └─ dependencies of libgcc displayed above
  │  │  │     │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │     │     └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │        └─ dependencies of libzlib displayed above
  │  │  └─ libfreetype6 2.14.3 [required: 2.14.3, h5e6c136_2]
  │  │     └─ dependencies of libfreetype6 displayed above
  │  ├─ kiwisolver 1.5.1 [required: >=1.3.1]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ libfreetype 2.14.3 [required: >=2.14.3]
  │  │  └─ dependencies of libfreetype displayed above
  │  ├─ libfreetype6 2.14.3 [required: >=2.14.3]
  │  │  └─ dependencies of libfreetype6 displayed above
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ numpy 2.5.3 [required: >=1.23,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ packaging 26.3 [required: >=20.0]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ pillow 12.3.0 [required: >=8]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  ├─ libfreetype 2.14.3 [required: >=2.14.3]
  │  │  │  └─ dependencies of libfreetype displayed above
  │  │  ├─ libfreetype6 2.14.3 [required: >=2.14.3]
  │  │  │  └─ dependencies of libfreetype6 displayed above
  │  │  ├─ libwebp-base 1.6.0 [required: >=1.6.0,<2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │     └─ dependencies of libgcc displayed above
  │  │  ├─ libtiff 4.7.2 [required: >=4.7.2,<4.8.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ lerc 4.2.0 [required: >=4.2.0,<5.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libdeflate 1.25 [required: >=1.25,<1.26.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libjpeg-turbo 3.2.0 [required: >=3.2.0,<4.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  ├─ liblzma 5.8.3 [required: >=5.8.3,<6.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libwebp-base 1.6.0 [required: >=1.6.0,<2.0a0]
  │  │  │  │  └─ dependencies of libwebp-base displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │        └─ dependencies of libzlib displayed above
  │  │  ├─ tk 8.6.13 [required: >=8.6.13,<8.7.0a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │     └─ dependencies of libzlib displayed above
  │  │  ├─ zlib-ng 2.3.3 [required: >=2.3.3,<2.4.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  ├─ openjpeg 2.5.4 [required: >=2.5.4,<3.0a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libtiff 4.7.2 [required: >=4.7.2,<4.8.0a0]
  │  │  │  │  └─ dependencies of libtiff displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  └─ libpng 1.6.58 [required: >=1.6.58,<1.7.0a0]
  │  │  │     └─ dependencies of libpng displayed above
  │  │  ├─ lcms2 2.19.1 [required: >=2.19.1,<3.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libjpeg-turbo 3.2.0 [required: >=3.2.0,<4.0a0]
  │  │  │  │  └─ dependencies of libjpeg-turbo displayed above
  │  │  │  └─ libtiff 4.7.2 [required: >=4.7.2,<4.8.0a0]
  │  │  │     └─ dependencies of libtiff displayed above
  │  │  ├─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ pthread-stubs 0.4 [required: any]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  ├─ xorg-libxau 1.0.12 [required: >=1.0.12,<2.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  └─ xorg-libxdmcp 1.1.5 [required: >=1.1.5,<2.0a0]
  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     └─ libgcc 16.2.0 [required: >=15]
  │  │  │        └─ dependencies of libgcc displayed above
  │  │  └─ libjpeg-turbo 3.2.0 [required: >=3.2.0,<4.0a0]
  │  │     └─ dependencies of libjpeg-turbo displayed above
  │  ├─ pyparsing 3.3.3 [required: >=2.3.1]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  ├─ python-dateutil 2.9.0.post0 [required: >=2.7]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ six 1.17.0 [required: >=1.5]
  │  │     └─ python 3.13.15 [required: any]
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ qhull 2020.2 [required: >=2020.2,<2020.3.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc-ng 16.2.0 [required: >=12]
  │  │  │  └─ libgcc 16.2.0 [required: 16.2.0, ha9f2e26_7]
  │  │  │     └─ dependencies of libgcc displayed above
  │  │  └─ libstdcxx-ng 16.2.0 [required: >=12]
  │  │     └─ libstdcxx 16.2.0 [required: 16.2.0, h934c35e_7]
  │  │        └─ dependencies of libstdcxx displayed above
  │  └─ tk 8.6.13 [required: >=8.6.13,<8.7.0a0]
  │     └─ dependencies of tk displayed above
  ├─ mizani 0.14.6 [required: >=0.14.0,<0.15.0]
  │  ├─ numpy 2.5.3 [required: >=1.23.5]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ pandas 3.0.6 [required: >=2.2.0]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ numpy 2.5.3 [required: >=1.25,<3]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ python-dateutil 2.9.0.post0 [required: >=2.8.2]
  │  │  │  └─ dependencies of python-dateutil displayed above
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ python 3.13.15 [required: >=3.11]
  │  ├─ python-dateutil 2.9.0.post0 [required: any]
  │  │  └─ dependencies of python-dateutil displayed above
  │  ├─ scipy 1.18.1 [required: >=1.8.0]
  │  │  └─ dependencies of scipy displayed above
  │  └─ tzdata 2026c [required: any]
  ├─ numpy 2.5.3 [required: >=1.23.5]
  │  └─ dependencies of numpy displayed above
  ├─ pandas 3.0.6 [required: >=2.2.0]
  │  └─ dependencies of pandas displayed above
  ├─ python 3.13.15 [required: >=3.11]
  ├─ scipy 1.18.1 [required: >=1.8.0]
  │  └─ dependencies of scipy displayed above
  └─ statsmodels 0.15.0 [required: >=0.14.6]
     ├─ python 3.13.15 [required: any]
     ├─ numpy 2.5.3 [required: >=1.25,<3]
     │  └─ dependencies of numpy displayed above
     ├─ scipy 1.18.1 [required: >=1.8,!=1.9.2]
     │  └─ dependencies of scipy displayed above
     ├─ pandas 3.0.6 [required: >=1.4,!=2.1.0]
     │  └─ dependencies of pandas displayed above
     ├─ patsy 1.0.3 [required: >=0.5.6]
     │  ├─ numpy 2.5.3 [required: >=1.4.0]
     │  │  └─ dependencies of numpy displayed above
     │  ├─ packaging 26.3 [required: any]
     │  │  └─ dependencies of packaging displayed above
     │  └─ python 3.13.15 [required: any]
     ├─ packaging 26.3 [required: >=21.3]
     │  └─ dependencies of packaging displayed above
     ├─ formulaic 1.2.2 [required: >=1.1.0]
     │  ├─ interface_meta 1.3.0 [required: >=1.2]
     │  │  └─ python 3.13.15 [required: >=3.9]
     │  ├─ narwhals 2.26.0 [required: >=1.17]
     │  │  └─ python 3.13.15 [required: any]
     │  ├─ numpy 2.5.3 [required: >=1.20]
     │  │  └─ dependencies of numpy displayed above
     │  ├─ pandas 3.0.6 [required: >=1.3]
     │  │  └─ dependencies of pandas displayed above
     │  ├─ python 3.13.15 [required: >=3.10]
     │  ├─ scipy 1.18.1 [required: >=1.6]
     │  │  └─ dependencies of scipy displayed above
     │  ├─ typing-extensions 4.16.0 [required: >=4.2]
     │  │  └─ typing_extensions 4.16.0 [required: ==4.16.0, pyhcf101f3_0]
     │  │     └─ python 3.13.15 [required: any]
     │  └─ wrapt 2.5.0 [required: >=1.17]
     │     ├─ python 3.13.15 [required: any]
     │     ├─ __glibc [required: >=2.17,<3.0.a0]
     │     ├─ libgcc 16.2.0 [required: >=15]
     │     │  └─ dependencies of libgcc displayed above
     │     └─ python_abi 3.13 [required: 3.13.*, *_cp313]
     ├─ __glibc [required: >=2.17,<3.0.a0]
     ├─ libgcc 16.2.0 [required: >=15]
     │  └─ dependencies of libgcc displayed above
     └─ python_abi 3.13 [required: 3.13.*, *_cp313]
dash==4.5.2
  ├─ comm 0.2.3 [required: any]
  │  └─ python 3.13.15 [required: any]
  ├─ flask 3.1.3 [required: >=1.0.4]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ blinker 1.9.0 [required: >=1.9.0]
  │  │  └─ python 3.13.15 [required: >=3.9]
  │  ├─ click 8.5.0 [required: >=8.1.3]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ itsdangerous 2.2.0 [required: >=2.2.0]
  │  │  └─ python 3.13.15 [required: >=3.9]
  │  ├─ jinja2 3.1.6 [required: >=3.1.2]
  │  │  ├─ markupsafe 3.0.3 [required: >=2.0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ markupsafe 3.0.3 [required: >=2.1.1]
  │  │  └─ dependencies of markupsafe displayed above
  │  └─ werkzeug 3.1.9 [required: >=3.1.0]
  │     ├─ markupsafe 3.0.3 [required: >=2.1.1]
  │     │  └─ dependencies of markupsafe displayed above
  │     └─ python 3.13.15 [required: any]
  ├─ importlib-metadata 9.0.1 [required: any]
  │  ├─ python 3.13.15 [required: any]
  │  └─ zipp 4.1.0 [required: >=3.20]
  │     └─ python 3.13.15 [required: any]
  ├─ janus 2.1.1 [required: >=1.0.0]
  │  └─ python 3.13.15 [required: any]
  ├─ nest-asyncio 1.6.0 [required: any]
  │  └─ python 3.13.15 [required: >=3.9]
  ├─ plotly 7.2.0 [required: >=5.0.0]
  │  ├─ narwhals 2.26.0 [required: >=1.15.1]
  │  │  └─ dependencies of narwhals displayed above
  │  ├─ packaging 26.3 [required: any]
  │  │  └─ dependencies of packaging displayed above
  │  └─ python 3.13.15 [required: >=3.11]
  ├─ pydantic 2.13.5 [required: >=2.10]
  │  ├─ typing-inspection 0.4.4 [required: >=0.4.2]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ typing_extensions 4.16.0 [required: >=4.15.0]
  │  │     └─ dependencies of typing_extensions displayed above
  │  ├─ typing_extensions 4.16.0 [required: >=4.14.1]
  │  │  └─ dependencies of typing_extensions displayed above
  │  ├─ python 3.13.15 [required: any]
  │  ├─ annotated-types 0.8.0 [required: >=0.6.0]
  │  │  ├─ python 3.13.15 [required: >=3.10]
  │  │  └─ typing-extensions 4.16.0 [required: >=4.0.0]
  │  │     └─ dependencies of typing-extensions displayed above
  │  └─ pydantic-core 2.46.5 [required: 2.46.5]
  │     ├─ python 3.13.15 [required: any]
  │     ├─ typing-extensions 4.16.0 [required: >=4.6.0,!=4.7.0]
  │     │  └─ dependencies of typing-extensions displayed above
  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     ├─ libgcc 16.2.0 [required: >=15]
  │     │  └─ dependencies of libgcc displayed above
  │     └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ python 3.13.15 [required: >=3.11]
  ├─ requests 2.34.2 [required: any]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ certifi 2026.7.22 [required: >=2023.5.7]
  │  │  └─ python 3.13.15 [required: >=3.10]
  │  ├─ charset-normalizer 3.5.1 [required: >=2,<4]
  │  │  └─ python 3.13.15 [required: >=3.10]
  │  ├─ idna 3.20 [required: >=2.5,<4]
  │  │  └─ python 3.13.15 [required: any]
  │  └─ urllib3 2.8.0 [required: >=1.26,<3]
  │     ├─ backports.zstd 1.7.0 [required: >=1.0.0]
  │     │  ├─ python 3.13.15 [required: any]
  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  ├─ libgcc 16.2.0 [required: >=15]
  │     │  │  └─ dependencies of libgcc displayed above
  │     │  ├─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │     │  │  └─ dependencies of zstd displayed above
  │     │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │     ├─ brotli-python 1.2.0 [required: >=1.2.0]
  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  ├─ libgcc 16.2.0 [required: >=15]
  │     │  │  └─ dependencies of libgcc displayed above
  │     │  ├─ libstdcxx 16.2.0 [required: >=15]
  │     │  │  └─ dependencies of libstdcxx displayed above
  │     │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │     │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │     ├─ h2 4.4.1 [required: >=4,<5]
  │     │  ├─ python 3.13.15 [required: any]
  │     │  ├─ hyperframe 6.1.0 [required: >=6.1,<7]
  │     │  │  └─ python 3.13.15 [required: >=3.9]
  │     │  └─ hpack 4.2.0 [required: >=4.2,<5]
  │     │     └─ python 3.13.15 [required: >=3.10]
  │     ├─ pysocks 1.7.1 [required: >=1.5.6,<2.0,!=1.5.7]
  │     │  ├─ __unix [required: any]
  │     │  └─ python 3.13.15 [required: >=3.9]
  │     └─ python 3.13.15 [required: >=3.11]
  ├─ retrying 1.4.2 [required: any]
  │  └─ python 3.13.15 [required: any]
  ├─ setuptools 84.0.0 [required: any]
  │  └─ python 3.13.15 [required: >=3.10]
  ├─ typing_extensions 4.16.0 [required: >=4.1.1]
  │  └─ dependencies of typing_extensions displayed above
  └─ werkzeug 3.1.9 [required: any]
     └─ dependencies of werkzeug displayed above
lmfit==1.3.4
  ├─ asteval 1.0.10 [required: >=1.0.0]
  │  ├─ numpy 2.5.3 [required: >=1.22]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ pip 26.2.1 [required: any]
  │  │  └─ python 3.13.15 [required: >=3.13.0a0]
  │  ├─ python 3.13.15 [required: >=3.10]
  │  ├─ setuptools 84.0.0 [required: any]
  │  │  └─ dependencies of setuptools displayed above
  │  └─ setuptools-scm 10.3.4 [required: any]
  │     ├─ python 3.13.15 [required: any]
  │     ├─ vcs_versioning 2.6.0 [required: >=2.5.0.dev0,<3]
  │     │  ├─ python 3.13.15 [required: any]
  │     │  ├─ packaging 26.3 [required: >=26.2]
  │     │  │  └─ dependencies of packaging displayed above
  │     │  └─ typing_extensions 4.16.0 [required: >=4.1]
  │     │     └─ dependencies of typing_extensions displayed above
  │     ├─ packaging 26.3 [required: >=20]
  │     │  └─ dependencies of packaging displayed above
  │     ├─ setuptools 84.0.0 [required: any]
  │     │  └─ dependencies of setuptools displayed above
  │     ├─ tomli 2.4.1 [required: >=1]
  │     │  └─ python 3.13.15 [required: any]
  │     └─ typing_extensions 4.16.0 [required: >=4.1]
  │        └─ dependencies of typing_extensions displayed above
  ├─ dill 0.4.1 [required: >=0.3.4]
  │  └─ python 3.13.15 [required: any]
  ├─ numpy 2.5.3 [required: >=1.19]
  │  └─ dependencies of numpy displayed above
  ├─ pip 26.2.1 [required: any]
  │  └─ dependencies of pip displayed above
  ├─ python 3.13.15 [required: >=3.9]
  ├─ scipy 1.18.1 [required: >=1.6]
  │  └─ dependencies of scipy displayed above
  ├─ setuptools 84.0.0 [required: any]
  │  └─ dependencies of setuptools displayed above
  └─ uncertainties 3.2.3 [required: >=3.2.1]
     ├─ future 1.0.0 [required: any]
     │  └─ python 3.13.15 [required: >=3.9]
     ├─ numpy 2.5.3 [required: any]
     │  └─ dependencies of numpy displayed above
     └─ python 3.13.15 [required: >=3.9]
muparser==2.3.5
  ├─ libstdcxx 16.2.0 [required: >=15]
  │  └─ dependencies of libstdcxx displayed above
  ├─ libgcc 16.2.0 [required: >=15]
  │  └─ dependencies of libgcc displayed above
  └─ __glibc [required: >=2.17,<3.0.a0]
libjxl==0.12.0
  ├─ libstdcxx 16.2.0 [required: >=15]
  │  └─ dependencies of libstdcxx displayed above
  ├─ libgcc 16.2.0 [required: >=15]
  │  └─ dependencies of libgcc displayed above
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ libbrotlienc 1.2.0 [required: >=1.2.0,<1.3.0a0]
  │  └─ dependencies of libbrotlienc displayed above
  ├─ libbrotlidec 1.2.0 [required: >=1.2.0,<1.3.0a0]
  │  └─ dependencies of libbrotlidec displayed above
  └─ libhwy 1.4.0 [required: >=1.4.0,<1.5.0a0]
     ├─ __glibc [required: >=2.17,<3.0.a0]
     ├─ libgcc 16.2.0 [required: >=15]
     │  └─ dependencies of libgcc displayed above
     └─ libstdcxx 16.2.0 [required: >=15]
        └─ dependencies of libstdcxx displayed above
astropy==8.0.3
  ├─ aiohttp 3.14.3 [required: any]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ aiohappyeyeballs 2.7.1 [required: >=2.5.0]
  │  │  └─ python 3.13.15 [required: >=3.10]
  │  ├─ aiosignal 1.4.0 [required: >=1.4.0]
  │  │  ├─ frozenlist 1.8.0 [required: >=1.1.0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  ├─ python 3.13.15 [required: >=3.9]
  │  │  └─ typing_extensions 4.16.0 [required: >=4.2]
  │  │     └─ dependencies of typing_extensions displayed above
  │  ├─ attrs 26.1.0 [required: >=17.3.0]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ frozenlist 1.8.0 [required: >=1.1.1]
  │  │  └─ dependencies of frozenlist displayed above
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ multidict 6.7.1 [required: >=4.5,<7.0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ propcache 0.5.2 [required: >=0.2.0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ typing_extensions 4.16.0 [required: >=4.4]
  │  │  └─ dependencies of typing_extensions displayed above
  │  └─ yarl 1.24.5 [required: >=1.17.0,<2.0]
  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     ├─ idna 3.20 [required: >=2.0]
  │     │  └─ dependencies of idna displayed above
  │     ├─ libgcc 16.2.0 [required: >=14]
  │     │  └─ dependencies of libgcc displayed above
  │     ├─ multidict 6.7.1 [required: >=4.0]
  │     │  └─ dependencies of multidict displayed above
  │     ├─ propcache 0.5.2 [required: >=0.2.1]
  │     │  └─ dependencies of propcache displayed above
  │     ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │     └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ astropy-base 8.0.3 [required: >=8.0.3,<8.0.4.0a0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ astropy-iers-data 0.2026.12.14.0.39.43 [required: >=0.2026.10.19.0.52.1]
  │  │  └─ python 3.13.15 [required: >=3.11]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ numpy 2.5.3 [required: >=2.0]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ packaging 26.3 [required: >=25.0]
  │  │  └─ dependencies of packaging displayed above
  │  ├─ pyerfa 2.0.1.5 [required: >=2.0.1.3]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ numpy 2.5.3 [required: >=1.23,<3]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  └─ pyyaml 6.0.3 [required: >=6.0.0]
  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     ├─ libgcc 16.2.0 [required: >=14]
  │     │  └─ dependencies of libgcc displayed above
  │     ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │     ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │     └─ yaml 0.2.5 [required: >=0.2.5,<0.3.0a0]
  │        ├─ __glibc [required: >=2.17,<3.0.a0]
  │        └─ libgcc 16.2.0 [required: >=15]
  │           └─ dependencies of libgcc displayed above
  ├─ beautifulsoup4 4.15.0 [required: >=4.11.2]
  │  ├─ python 3.13.15 [required: >=3.10]
  │  ├─ soupsieve 2.10 [required: >=1.2]
  │  │  └─ python 3.13.15 [required: >=3.11]
  │  └─ typing-extensions 4.16.0 [required: any]
  │     └─ dependencies of typing-extensions displayed above
  ├─ bleach 6.4.0 [required: >=3.2.1]
  │  ├─ python 3.13.15 [required: any]
  │  └─ webencodings 0.5.1 [required: any]
  │     └─ python 3.13.15 [required: >=3.9]
  ├─ bottleneck 1.6.0 [required: >=1.4.0]
  │  ├─ numpy 2.5.3 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ python 3.13.15 [required: any]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ certifi 2026.7.22 [required: >=2022.6.15.1]
  │  └─ dependencies of certifi displayed above
  ├─ dask-core 2026.8.0 [required: >=2024.8.0]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ click 8.5.0 [required: >=8.1]
  │  │  └─ dependencies of click displayed above
  │  ├─ cloudpickle 3.1.2 [required: >=3.0.0]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ fsspec 2026.9.0 [required: >=2021.9.0]
  │  │  └─ python 3.13.15 [required: >=3.11]
  │  ├─ packaging 26.3 [required: >=20.0]
  │  │  └─ dependencies of packaging displayed above
  │  ├─ partd 1.4.2 [required: >=1.4.0]
  │  │  ├─ locket 1.0.0 [required: any]
  │  │  │  └─ python 3.13.15 [required: >=2.7,!=3.0.*,!=3.1.*,!=3.2.*,!=3.3.*]
  │  │  ├─ python 3.13.15 [required: >=3.9]
  │  │  └─ toolz 1.1.0 [required: any]
  │  │     └─ python 3.13.15 [required: >=3.10]
  │  ├─ pyyaml 6.0.3 [required: >=5.4.1]
  │  │  └─ dependencies of pyyaml displayed above
  │  ├─ toolz 1.1.0 [required: >=0.12.0]
  │  │  └─ dependencies of toolz displayed above
  │  └─ importlib-metadata 9.0.1 [required: >=4.13.0]
  │     └─ dependencies of importlib-metadata displayed above
  ├─ fsspec 2026.9.0 [required: >=2023.4.0]
  │  └─ dependencies of fsspec displayed above
  ├─ h5py 3.16.0 [required: >=3.11.0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ cached-property 2.0.1 [required: any]
  │  │  └─ cached_property 2.0.1 [required: >=2.0.1,<2.0.2.0a0]
  │  │     └─ python 3.13.15 [required: any]
  │  ├─ hdf5 1.14.6 [required: >=1.14.6,<1.14.7.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libaec 1.1.5 [required: >=1.1.5,<2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  ├─ libcurl 8.18.0 [required: >=8.18.0,<9.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ krb5 1.21.3 [required: >=1.21.3,<1.22.0a0]
  │  │  │  │  ├─ keyutils 1.6.3 [required: >=1.6.1,<2.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libedit 3.1.20250104 [required: >=3.1.20191231,<4.0a0]
  │  │  │  │  │  ├─ ncurses 6.6 [required: >=6.6,<7.0a0]
  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc-ng 16.2.0 [required: >=12]
  │  │  │  │  │  └─ dependencies of libgcc-ng displayed above
  │  │  │  │  ├─ libstdcxx-ng 16.2.0 [required: >=12]
  │  │  │  │  │  └─ dependencies of libstdcxx-ng displayed above
  │  │  │  │  └─ openssl 3.6.4 [required: >=3.3.1,<4.0a0]
  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │     ├─ ca-certificates 2026.11.20 [required: any]
  │  │  │  │     │  └─ __unix [required: any]
  │  │  │  │     └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │        └─ dependencies of libgcc displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libnghttp2 1.68.1 [required: >=1.67.0,<2.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ c-ares 1.34.8 [required: >=1.34.8,<2.0a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libev 4.33 [required: >=4.33,<5.0a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.7,<4.0a0]
  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  ├─ libssh2 1.11.1 [required: >=1.11.1,<2.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.7,<4.0a0]
  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  ├─ openssl 3.6.4 [required: >=3.5.4,<4.0a0]
  │  │  │  │  └─ dependencies of openssl displayed above
  │  │  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │     └─ dependencies of zstd displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libgfortran 16.2.0 [required: any]
  │  │  │  └─ dependencies of libgfortran displayed above
  │  │  ├─ libgfortran5 16.2.0 [required: >=14.3.0]
  │  │  │  └─ dependencies of libgfortran5 displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  └─ dependencies of libzlib displayed above
  │  │  └─ openssl 3.6.4 [required: >=3.5.5,<4.0a0]
  │  │     └─ dependencies of openssl displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ numpy 2.5.3 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ html5lib 1.1 [required: >=1.1]
  │  ├─ python 3.13.15 [required: >=3.9]
  │  ├─ six 1.17.0 [required: >=1.9]
  │  │  └─ dependencies of six displayed above
  │  └─ webencodings 0.5.1 [required: any]
  │     └─ dependencies of webencodings displayed above
  ├─ ipydatagrid 1.4.0 [required: >=1.1.13]
  │  ├─ bqplot 0.13.1 [required: >=0.11.6]
  │  │  ├─ ipywidgets 8.1.9 [required: >=7.6.0,<9]
  │  │  │  ├─ comm 0.2.3 [required: >=0.1.3]
  │  │  │  │  └─ dependencies of comm displayed above
  │  │  │  ├─ ipython 9.17.1 [required: >=6.1.0]
  │  │  │  │  ├─ __unix [required: any]
  │  │  │  │  ├─ ipython_pygments_lexers 1.1.1 [required: >=1.0.0]
  │  │  │  │  │  ├─ pygments 2.21.0 [required: any]
  │  │  │  │  │  │  └─ python 3.13.15 [required: any]
  │  │  │  │  │  └─ python 3.13.15 [required: >=3.9]
  │  │  │  │  ├─ jedi 0.20.0 [required: >=0.18.2]
  │  │  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  │  │  └─ parso 0.8.7 [required: >=0.8.6,<0.9.0]
  │  │  │  │  │     └─ python 3.13.15 [required: any]
  │  │  │  │  ├─ matplotlib-inline 0.2.2 [required: >=0.1.6]
  │  │  │  │  │  ├─ python 3.13.15 [required: >=3.10]
  │  │  │  │  │  └─ traitlets 5.16.1 [required: any]
  │  │  │  │  │     └─ python 3.13.15 [required: any]
  │  │  │  │  ├─ prompt-toolkit 3.0.53 [required: >=3.0.41,<3.1.0]
  │  │  │  │  │  ├─ python 3.13.15 [required: >=3.10]
  │  │  │  │  │  └─ wcwidth 0.9.1 [required: any]
  │  │  │  │  │     ├─ python 3.13.15 [required: any]
  │  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │  │  │     ├─ _python_abi3_support 1.0 [required: 1.*]
  │  │  │  │  │     │  ├─ cpython 3.13.15 [required: any]
  │  │  │  │  │     │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  │  │  │     │  │  └─ python_abi 3.13 [required: *, *_cp313]
  │  │  │  │  │     │  └─ python-gil 3.13.15 [required: any]
  │  │  │  │  │     │     ├─ cpython 3.13.15 [required: 3.13.15.*]
  │  │  │  │  │     │     │  └─ dependencies of cpython displayed above
  │  │  │  │  │     │     └─ python_abi 3.13 [required: *, *_cp313]
  │  │  │  │  │     └─ cpython 3.13.15 [required: >=3.11]
  │  │  │  │  │        └─ dependencies of cpython displayed above
  │  │  │  │  ├─ psutil 7.2.2 [required: >=7]
  │  │  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  │  │  ├─ pygments 2.21.0 [required: >=2.14.0]
  │  │  │  │  │  └─ dependencies of pygments displayed above
  │  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  │  ├─ stack_data 0.6.3 [required: >=0.6.0]
  │  │  │  │  │  ├─ asttokens 3.0.2 [required: any]
  │  │  │  │  │  │  └─ python 3.13.15 [required: >=3.10]
  │  │  │  │  │  ├─ executing 2.2.1 [required: any]
  │  │  │  │  │  │  └─ python 3.13.15 [required: >=3.10]
  │  │  │  │  │  ├─ pure_eval 0.2.4 [required: any]
  │  │  │  │  │  │  └─ python 3.13.15 [required: >=3.11]
  │  │  │  │  │  └─ python 3.13.15 [required: >=3.9]
  │  │  │  │  ├─ traitlets 5.16.1 [required: >=5.13.0]
  │  │  │  │  │  └─ dependencies of traitlets displayed above
  │  │  │  │  ├─ typing_extensions 4.16.0 [required: >=4.6]
  │  │  │  │  │  └─ dependencies of typing_extensions displayed above
  │  │  │  │  └─ pexpect 4.9.0 [required: >4.6]
  │  │  │  │     ├─ ptyprocess 0.7.0 [required: >=0.5]
  │  │  │  │     │  └─ python 3.13.15 [required: >=3.9]
  │  │  │  │     └─ python 3.13.15 [required: >=3.9]
  │  │  │  ├─ jupyterlab_widgets 3.0.17 [required: >=3.0.17,<3.1.0]
  │  │  │  │  └─ python 3.13.15 [required: any]
  │  │  │  ├─ python 3.13.15 [required: >=3.10]
  │  │  │  ├─ traitlets 5.16.1 [required: >=4.3.1]
  │  │  │  │  └─ dependencies of traitlets displayed above
  │  │  │  └─ widgetsnbextension 4.0.16 [required: >=4.0.16,<4.1.0]
  │  │  │     └─ python 3.13.15 [required: >=3.10]
  │  │  ├─ numpy 2.5.3 [required: >=1.10.4]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ pandas 3.0.6 [required: >=1.0.0]
  │  │  │  └─ dependencies of pandas displayed above
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ traitlets 5.16.1 [required: >=4.3.0,<6.0]
  │  │  │  └─ dependencies of traitlets displayed above
  │  │  ├─ traittypes 0.2.3 [required: >=0.0.6]
  │  │  │  ├─ python 3.13.15 [required: >=3.9]
  │  │  │  └─ traitlets 5.16.1 [required: >=4.2.2,<6.0]
  │  │  │     └─ dependencies of traitlets displayed above
  │  │  └─ bqscales 0.3.7 [required: >=0.3.3,<0.4]
  │  │     ├─ ipywidgets 8.1.9 [required: >=8.0.1,<9]
  │  │     │  └─ dependencies of ipywidgets displayed above
  │  │     ├─ numpy 2.5.3 [required: any]
  │  │     │  └─ dependencies of numpy displayed above
  │  │     └─ python 3.13.15 [required: >=3.10]
  │  ├─ ipywidgets 8.1.9 [required: >=7.6,<9]
  │  │  └─ dependencies of ipywidgets displayed above
  │  ├─ pandas 3.0.6 [required: >=1.3.5]
  │  │  └─ dependencies of pandas displayed above
  │  ├─ py2vega 0.7.0 [required: >=0.5]
  │  │  ├─ gast 0.7.0 [required: >=0.7,<0.8]
  │  │  │  └─ python 3.13.15 [required: >=3.10]
  │  │  └─ python 3.13.15 [required: >=3.10]
  │  └─ python 3.13.15 [required: any]
  ├─ ipykernel 7.3.0 [required: >=6.16.0]
  │  ├─ __linux [required: any]
  │  ├─ comm 0.2.3 [required: >=0.1.1]
  │  │  └─ dependencies of comm displayed above
  │  ├─ debugpy 1.8.22 [required: >=1.6.5]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ ipython 9.17.1 [required: >=7.23.1]
  │  │  └─ dependencies of ipython displayed above
  │  ├─ jupyter_client 8.10.0 [required: >=8.9.0]
  │  │  ├─ jupyter_core 5.9.1 [required: >=5.1]
  │  │  │  ├─ __unix [required: any]
  │  │  │  ├─ python 3.13.15 [required: >=3.10]
  │  │  │  ├─ platformdirs 4.12.0 [required: >=2.5]
  │  │  │  │  └─ python 3.13.15 [required: any]
  │  │  │  └─ traitlets 5.16.1 [required: >=5.3]
  │  │  │     └─ dependencies of traitlets displayed above
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ python-dateutil 2.9.0.post0 [required: >=2.8.2]
  │  │  │  └─ dependencies of python-dateutil displayed above
  │  │  ├─ pyzmq 27.2.0 [required: >=25.0]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ zeromq 4.3.5 [required: >=4.3.5,<4.4.0a0]
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libsodium 1.0.20 [required: >=1.0.20,<1.0.21.0a0]
  │  │  │  │  │  └─ libgcc-ng 16.2.0 [required: >=12]
  │  │  │  │  │     └─ dependencies of libgcc-ng displayed above
  │  │  │  │  └─ krb5 1.21.3 [required: >=1.21.3,<1.22.0a0]
  │  │  │  │     └─ dependencies of krb5 displayed above
  │  │  │  ├─ _python_abi3_support 1.0 [required: 1.*]
  │  │  │  │  └─ dependencies of _python_abi3_support displayed above
  │  │  │  └─ cpython 3.13.15 [required: >=3.12]
  │  │  │     └─ dependencies of cpython displayed above
  │  │  ├─ tornado 6.5.10 [required: >=6.4.1]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  ├─ traitlets 5.16.1 [required: >=5.3]
  │  │  │  └─ dependencies of traitlets displayed above
  │  │  └─ typing_extensions 4.16.0 [required: >=4.13.0]
  │  │     └─ dependencies of typing_extensions displayed above
  │  ├─ jupyter_core 5.9.1 [required: >=5.1,!=6.0.*]
  │  │  └─ dependencies of jupyter_core displayed above
  │  ├─ matplotlib-inline 0.2.2 [required: >=0.1]
  │  │  └─ dependencies of matplotlib-inline displayed above
  │  ├─ nest-asyncio2 1.7.3 [required: >=1.7.0]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ packaging 26.3 [required: >=22]
  │  │  └─ dependencies of packaging displayed above
  │  ├─ psutil 7.2.2 [required: >=5.7]
  │  │  └─ dependencies of psutil displayed above
  │  ├─ python 3.13.15 [required: any]
  │  ├─ pyzmq 27.2.0 [required: >=25]
  │  │  └─ dependencies of pyzmq displayed above
  │  ├─ tornado 6.5.10 [required: >=6.4.1]
  │  │  └─ dependencies of tornado displayed above
  │  └─ traitlets 5.16.1 [required: >=5.4.0]
  │     └─ dependencies of traitlets displayed above
  ├─ ipython 9.17.1 [required: >=8.0.0]
  │  └─ dependencies of ipython displayed above
  ├─ ipywidgets 8.1.9 [required: >=7.7.3]
  │  └─ dependencies of ipywidgets displayed above
  ├─ jplephem 2.24 [required: >=2.17.0]
  │  ├─ numpy 2.5.3 [required: any]
  │  │  └─ dependencies of numpy displayed above
  │  └─ python 3.13.15 [required: >=3.10]
  ├─ matplotlib-base 3.10.9 [required: >=3.8.4]
  │  └─ dependencies of matplotlib-base displayed above
  ├─ mpmath 1.4.1 [required: >=1.2.1]
  │  └─ python 3.13.15 [required: >=3.10]
  ├─ narwhals 2.26.0 [required: >=1.42.0]
  │  └─ dependencies of narwhals displayed above
  ├─ pandas 3.0.6 [required: >=2.2.2]
  │  └─ dependencies of pandas displayed above
  ├─ pyarrow 23.0.1 [required: >=16.0]
  │  ├─ libarrow-acero 23.0.1 [required: 23.0.1.*]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libarrow 23.0.1 [required: 23.0.1, hf605819_4_cpu]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ aws-crt-cpp 0.37.3 [required: >=0.37.3,<0.37.4.0a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ aws-c-sdkutils 0.2.4 [required: >=0.2.4,<0.2.5.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  └─ aws-c-common 0.12.6 [required: >=0.12.6,<0.12.7.0a0]
  │  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │     └─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │        └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ aws-c-io 0.26.1 [required: >=0.26.1,<0.26.2.0a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ aws-c-common 0.12.6 [required: >=0.12.6,<0.12.7.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-c-common displayed above
  │  │  │  │  │  ├─ aws-c-cal 0.9.13 [required: >=0.9.13,<0.9.14.0a0]
  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  ├─ aws-c-common 0.12.6 [required: >=0.12.6,<0.12.7.0a0]
  │  │  │  │  │  │  │  └─ dependencies of aws-c-common displayed above
  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.4,<4.0a0]
  │  │  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  │  │  └─ s2n 1.7.1 [required: >=1.7.1,<1.7.2.0a0]
  │  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │  │  │     └─ openssl 3.6.4 [required: >=3.5.5,<4.0a0]
  │  │  │  │  │        └─ dependencies of openssl displayed above
  │  │  │  │  ├─ aws-c-s3 0.11.5 [required: >=0.11.5,<0.11.6.0a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ aws-c-common 0.12.6 [required: >=0.12.6,<0.12.7.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-c-common displayed above
  │  │  │  │  │  ├─ aws-checksums 0.2.10 [required: >=0.2.10,<0.2.11.0a0]
  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  └─ aws-c-common 0.12.6 [required: >=0.12.6,<0.12.7.0a0]
  │  │  │  │  │  │     └─ dependencies of aws-c-common displayed above
  │  │  │  │  │  ├─ aws-c-cal 0.9.13 [required: >=0.9.13,<0.9.14.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-c-cal displayed above
  │  │  │  │  │  ├─ openssl 3.6.4 [required: >=3.5.5,<4.0a0]
  │  │  │  │  │  │  └─ dependencies of openssl displayed above
  │  │  │  │  │  ├─ aws-c-http 0.10.10 [required: >=0.10.10,<0.10.11.0a0]
  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  ├─ aws-c-common 0.12.6 [required: >=0.12.6,<0.12.7.0a0]
  │  │  │  │  │  │  │  └─ dependencies of aws-c-common displayed above
  │  │  │  │  │  │  ├─ aws-c-io 0.26.1 [required: >=0.26.1,<0.26.2.0a0]
  │  │  │  │  │  │  │  └─ dependencies of aws-c-io displayed above
  │  │  │  │  │  │  ├─ aws-c-cal 0.9.13 [required: >=0.9.13,<0.9.14.0a0]
  │  │  │  │  │  │  │  └─ dependencies of aws-c-cal displayed above
  │  │  │  │  │  │  └─ aws-c-compression 0.3.2 [required: >=0.3.2,<0.3.3.0a0]
  │  │  │  │  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │     └─ aws-c-common 0.12.6 [required: >=0.12.6,<0.12.7.0a0]
  │  │  │  │  │  │        └─ dependencies of aws-c-common displayed above
  │  │  │  │  │  ├─ aws-c-auth 0.9.6 [required: >=0.9.6,<0.9.7.0a0]
  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  ├─ aws-c-http 0.10.10 [required: >=0.10.10,<0.10.11.0a0]
  │  │  │  │  │  │  │  └─ dependencies of aws-c-http displayed above
  │  │  │  │  │  │  ├─ aws-c-cal 0.9.13 [required: >=0.9.13,<0.9.14.0a0]
  │  │  │  │  │  │  │  └─ dependencies of aws-c-cal displayed above
  │  │  │  │  │  │  ├─ aws-c-common 0.12.6 [required: >=0.12.6,<0.12.7.0a0]
  │  │  │  │  │  │  │  └─ dependencies of aws-c-common displayed above
  │  │  │  │  │  │  ├─ aws-c-io 0.26.1 [required: >=0.26.1,<0.26.2.0a0]
  │  │  │  │  │  │  │  └─ dependencies of aws-c-io displayed above
  │  │  │  │  │  │  └─ aws-c-sdkutils 0.2.4 [required: >=0.2.4,<0.2.5.0a0]
  │  │  │  │  │  │     └─ dependencies of aws-c-sdkutils displayed above
  │  │  │  │  │  └─ aws-c-io 0.26.1 [required: >=0.26.1,<0.26.2.0a0]
  │  │  │  │  │     └─ dependencies of aws-c-io displayed above
  │  │  │  │  ├─ aws-c-event-stream 0.5.9 [required: >=0.5.9,<0.5.10.0a0]
  │  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ aws-checksums 0.2.10 [required: >=0.2.10,<0.2.11.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-checksums displayed above
  │  │  │  │  │  ├─ aws-c-common 0.12.6 [required: >=0.12.6,<0.12.7.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-c-common displayed above
  │  │  │  │  │  └─ aws-c-io 0.26.1 [required: >=0.26.1,<0.26.2.0a0]
  │  │  │  │  │     └─ dependencies of aws-c-io displayed above
  │  │  │  │  ├─ aws-c-auth 0.9.6 [required: >=0.9.6,<0.9.7.0a0]
  │  │  │  │  │  └─ dependencies of aws-c-auth displayed above
  │  │  │  │  ├─ aws-c-common 0.12.6 [required: >=0.12.6,<0.12.7.0a0]
  │  │  │  │  │  └─ dependencies of aws-c-common displayed above
  │  │  │  │  ├─ aws-c-mqtt 0.14.0 [required: >=0.14.0,<0.14.1.0a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ aws-c-http 0.10.10 [required: >=0.10.10,<0.10.11.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-c-http displayed above
  │  │  │  │  │  ├─ aws-c-io 0.26.1 [required: >=0.26.1,<0.26.2.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-c-io displayed above
  │  │  │  │  │  └─ aws-c-common 0.12.6 [required: >=0.12.6,<0.12.7.0a0]
  │  │  │  │  │     └─ dependencies of aws-c-common displayed above
  │  │  │  │  ├─ aws-c-http 0.10.10 [required: >=0.10.10,<0.10.11.0a0]
  │  │  │  │  │  └─ dependencies of aws-c-http displayed above
  │  │  │  │  └─ aws-c-cal 0.9.13 [required: >=0.9.13,<0.9.14.0a0]
  │  │  │  │     └─ dependencies of aws-c-cal displayed above
  │  │  │  ├─ aws-sdk-cpp 1.11.747 [required: >=1.11.747,<1.11.748.0a0]
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ aws-crt-cpp 0.37.3 [required: >=0.37.3,<0.37.4.0a0]
  │  │  │  │  │  └─ dependencies of aws-crt-cpp displayed above
  │  │  │  │  ├─ libcurl 8.18.0 [required: >=8.18.0,<9.0a0]
  │  │  │  │  │  └─ dependencies of libcurl displayed above
  │  │  │  │  ├─ aws-c-event-stream 0.5.9 [required: >=0.5.9,<0.5.10.0a0]
  │  │  │  │  │  └─ dependencies of aws-c-event-stream displayed above
  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  └─ aws-c-common 0.12.6 [required: >=0.12.6,<0.12.7.0a0]
  │  │  │  │     └─ dependencies of aws-c-common displayed above
  │  │  │  ├─ azure-core-cpp 1.16.2 [required: >=1.16.2,<1.16.3.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libcurl 8.18.0 [required: >=8.18.0,<9.0a0]
  │  │  │  │  │  └─ dependencies of libcurl displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.4,<4.0a0]
  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  ├─ azure-identity-cpp 1.13.3 [required: >=1.13.3,<1.13.4.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ azure-core-cpp 1.16.2 [required: >=1.16.2,<1.16.3.0a0]
  │  │  │  │  │  └─ dependencies of azure-core-cpp displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.5,<4.0a0]
  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  ├─ azure-storage-blobs-cpp 12.16.0 [required: >=12.16.0,<12.16.1.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ azure-core-cpp 1.16.2 [required: >=1.16.2,<1.16.3.0a0]
  │  │  │  │  │  └─ dependencies of azure-core-cpp displayed above
  │  │  │  │  ├─ azure-storage-common-cpp 12.13.0 [required: >=12.13.0,<12.13.1.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ azure-core-cpp 1.16.2 [required: >=1.16.2,<1.16.3.0a0]
  │  │  │  │  │  │  └─ dependencies of azure-core-cpp displayed above
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  ├─ libxml2 2.15.1 [required: any]
  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  ├─ icu 75.1 [required: >=75.1,<76.0a0]
  │  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  │  ├─ libgcc-ng 16.2.0 [required: >=12]
  │  │  │  │  │  │  │  │  └─ dependencies of libgcc-ng displayed above
  │  │  │  │  │  │  │  └─ libstdcxx-ng 16.2.0 [required: >=12]
  │  │  │  │  │  │  │     └─ dependencies of libstdcxx-ng displayed above
  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  ├─ liblzma 5.8.3 [required: >=5.8.1,<6.0a0]
  │  │  │  │  │  │  │  └─ dependencies of liblzma displayed above
  │  │  │  │  │  │  ├─ libxml2-16 2.15.1 [required: 2.15.1, ha9997c6_0]
  │  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  │  ├─ icu 75.1 [required: >=75.1,<76.0a0]
  │  │  │  │  │  │  │  │  └─ dependencies of icu displayed above
  │  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  │  │  │  │  │  │  └─ dependencies of libiconv displayed above
  │  │  │  │  │  │  │  ├─ liblzma 5.8.3 [required: >=5.8.1,<6.0a0]
  │  │  │  │  │  │  │  │  └─ dependencies of liblzma displayed above
  │  │  │  │  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │  │  │  │     └─ dependencies of libzlib displayed above
  │  │  │  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │  │  │     └─ dependencies of libzlib displayed above
  │  │  │  │  │  ├─ libxml2-16 2.15.1 [required: >=2.14.6]
  │  │  │  │  │  │  └─ dependencies of libxml2-16 displayed above
  │  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.6,<4.0a0]
  │  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ azure-storage-files-datalake-cpp 12.14.0 [required: >=12.14.0,<12.14.1.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ azure-core-cpp 1.16.2 [required: >=1.16.2,<1.16.3.0a0]
  │  │  │  │  │  └─ dependencies of azure-core-cpp displayed above
  │  │  │  │  ├─ azure-storage-blobs-cpp 12.16.0 [required: >=12.16.0,<12.16.1.0a0]
  │  │  │  │  │  └─ dependencies of azure-storage-blobs-cpp displayed above
  │  │  │  │  ├─ azure-storage-common-cpp 12.13.0 [required: >=12.13.0,<12.13.1.0a0]
  │  │  │  │  │  └─ dependencies of azure-storage-common-cpp displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ bzip2 1.0.8 [required: >=1.0.8,<2.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  ├─ glog 0.7.1 [required: >=0.7.1,<0.8.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ gflags 2.3.1 [required: >=2.3.0,<2.4.0a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libabseil 20260107.1 [required: >=20260107.1,<20260108.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libbrotlidec 1.2.0 [required: >=1.2.0,<1.3.0a0]
  │  │  │  │  └─ dependencies of libbrotlidec displayed above
  │  │  │  ├─ libbrotlienc 1.2.0 [required: >=1.2.0,<1.3.0a0]
  │  │  │  │  └─ dependencies of libbrotlienc displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libgoogle-cloud 2.39.0 [required: >=2.39.0,<2.40.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libabseil 20260107.1 [required: >=20260107.0,<20260108.0a0]
  │  │  │  │  │  └─ dependencies of libabseil displayed above
  │  │  │  │  ├─ libcurl 8.18.0 [required: >=8.18.0,<9.0a0]
  │  │  │  │  │  └─ dependencies of libcurl displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libgrpc 1.78.1 [required: >=1.78.0,<1.79.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ c-ares 1.34.8 [required: >=1.34.6,<2.0a0]
  │  │  │  │  │  │  └─ dependencies of c-ares displayed above
  │  │  │  │  │  ├─ libabseil 20260107.1 [required: >=20260107.1,<20260108.0a0]
  │  │  │  │  │  │  └─ dependencies of libabseil displayed above
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ libprotobuf 6.33.5 [required: >=6.33.5,<6.33.6.0a0]
  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  ├─ libabseil 20260107.1 [required: >=20260107.1,<20260108.0a0]
  │  │  │  │  │  │  │  └─ dependencies of libabseil displayed above
  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  │     └─ dependencies of libzlib displayed above
  │  │  │  │  │  ├─ libre2-11 2025.11.05 [required: >=2025.11.5]
  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  ├─ libabseil 20260107.1 [required: >=20260107.0,<20260108.0a0]
  │  │  │  │  │  │  │  └─ dependencies of libabseil displayed above
  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  │  ├─ openssl 3.6.4 [required: >=3.5.5,<4.0a0]
  │  │  │  │  │  │  └─ dependencies of openssl displayed above
  │  │  │  │  │  └─ re2 2025.11.05 [required: any]
  │  │  │  │  │     └─ libre2-11 2025.11.05 [required: 2025.11.05, h0dc7533_1]
  │  │  │  │  │        └─ dependencies of libre2-11 displayed above
  │  │  │  │  ├─ libprotobuf 6.33.5 [required: >=6.33.5,<6.33.6.0a0]
  │  │  │  │  │  └─ dependencies of libprotobuf displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.5,<4.0a0]
  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  ├─ libgoogle-cloud-storage 2.39.0 [required: >=2.39.0,<2.40.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libabseil 20260107.1 [required: any]
  │  │  │  │  │  └─ dependencies of libabseil displayed above
  │  │  │  │  ├─ libcrc32c 1.1.2 [required: >=1.1.2,<1.2.0a0]
  │  │  │  │  │  ├─ libgcc-ng 16.2.0 [required: >=9.4.0]
  │  │  │  │  │  │  └─ dependencies of libgcc-ng displayed above
  │  │  │  │  │  └─ libstdcxx-ng 16.2.0 [required: >=9.4.0]
  │  │  │  │  │     └─ dependencies of libstdcxx-ng displayed above
  │  │  │  │  ├─ libcurl 8.18.0 [required: any]
  │  │  │  │  │  └─ dependencies of libcurl displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libgoogle-cloud 2.39.0 [required: 2.39.0, h9d11ab5_1]
  │  │  │  │  │  └─ dependencies of libgoogle-cloud displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  └─ openssl 3.6.4 [required: any]
  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  ├─ libopentelemetry-cpp 1.21.0 [required: >=1.21.0,<1.22.0a0]
  │  │  │  │  ├─ libabseil 20260107.1 [required: >=20260107.0,<20260108.0a0]
  │  │  │  │  │  └─ dependencies of libabseil displayed above
  │  │  │  │  ├─ libcurl 8.18.0 [required: >=8.18.0,<9.0a0]
  │  │  │  │  │  └─ dependencies of libcurl displayed above
  │  │  │  │  ├─ libgrpc 1.78.1 [required: >=1.78.0,<1.79.0a0]
  │  │  │  │  │  └─ dependencies of libgrpc displayed above
  │  │  │  │  ├─ libopentelemetry-cpp-headers 1.21.0 [required: 1.21.0, ha770c72_2]
  │  │  │  │  ├─ libprotobuf 6.33.5 [required: >=6.33.5,<6.33.6.0a0]
  │  │  │  │  │  └─ dependencies of libprotobuf displayed above
  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  ├─ nlohmann_json 3.12.0 [required: any]
  │  │  │  │  └─ prometheus-cpp 1.3.0 [required: >=1.3.0,<1.4.0a0]
  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │     ├─ libcurl 8.18.0 [required: >=8.10.1,<9.0a0]
  │  │  │  │     │  └─ dependencies of libcurl displayed above
  │  │  │  │     ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │  │     ├─ libstdcxx 16.2.0 [required: >=13]
  │  │  │  │     │  └─ dependencies of libstdcxx displayed above
  │  │  │  │     ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │     │  └─ dependencies of libzlib displayed above
  │  │  │  │     └─ zlib 1.3.2 [required: any]
  │  │  │  │        ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │        └─ libzlib 1.3.2 [required: 1.3.2, h25fd6f3_3]
  │  │  │  │           └─ dependencies of libzlib displayed above
  │  │  │  ├─ libprotobuf 6.33.5 [required: >=6.33.5,<6.33.6.0a0]
  │  │  │  │  └─ dependencies of libprotobuf displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  ├─ lz4-c 1.10.0 [required: >=1.10.0,<1.11.0a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ orc 2.3.0 [required: >=2.3.0,<2.3.1.0a0]
  │  │  │  │  ├─ tzdata 2026c [required: any]
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ lz4-c 1.10.0 [required: >=1.10.0,<1.11.0a0]
  │  │  │  │  │  └─ dependencies of lz4-c displayed above
  │  │  │  │  ├─ snappy 1.2.2 [required: >=1.2.2,<1.3.0a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libabseil 20260107.1 [required: *, cxx17*]
  │  │  │  │  │  └─ dependencies of libabseil displayed above
  │  │  │  │  ├─ libprotobuf 6.33.5 [required: >=6.33.5,<6.33.6.0a0]
  │  │  │  │  │  └─ dependencies of libprotobuf displayed above
  │  │  │  │  ├─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │  │  │  └─ dependencies of zstd displayed above
  │  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │     └─ dependencies of libzlib displayed above
  │  │  │  ├─ snappy 1.2.2 [required: >=1.2.2,<1.3.0a0]
  │  │  │  │  └─ dependencies of snappy displayed above
  │  │  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │     └─ dependencies of zstd displayed above
  │  │  ├─ libarrow-compute 23.0.1 [required: 23.0.1, h53684a4_4_cpu]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libarrow 23.0.1 [required: 23.0.1, hf605819_4_cpu]
  │  │  │  │  └─ dependencies of libarrow displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libre2-11 2025.11.05 [required: >=2025.11.5]
  │  │  │  │  └─ dependencies of libre2-11 displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libutf8proc 2.11.3 [required: >=2.11.3,<2.12.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  └─ re2 2025.11.05 [required: any]
  │  │  │     └─ dependencies of re2 displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │     └─ dependencies of libstdcxx displayed above
  │  ├─ libarrow-dataset 23.0.1 [required: 23.0.1.*]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libarrow 23.0.1 [required: 23.0.1, hf605819_4_cpu]
  │  │  │  └─ dependencies of libarrow displayed above
  │  │  ├─ libarrow-acero 23.0.1 [required: 23.0.1, h635bf11_4_cpu]
  │  │  │  └─ dependencies of libarrow-acero displayed above
  │  │  ├─ libarrow-compute 23.0.1 [required: 23.0.1, h53684a4_4_cpu]
  │  │  │  └─ dependencies of libarrow-compute displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libparquet 23.0.1 [required: 23.0.1, h7376487_4_cpu]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libarrow 23.0.1 [required: 23.0.1, hf605819_4_cpu]
  │  │  │  │  └─ dependencies of libarrow displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libthrift 0.22.0 [required: >=0.22.0,<0.22.1.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libevent 2.1.12 [required: >=2.1.12,<2.1.13.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.8,<4.0a0]
  │  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.6,<4.0a0]
  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  └─ openssl 3.6.4 [required: >=3.5.5,<4.0a0]
  │  │  │     └─ dependencies of openssl displayed above
  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │     └─ dependencies of libstdcxx displayed above
  │  ├─ libarrow-substrait 23.0.1 [required: 23.0.1.*]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libabseil 20260107.1 [required: >=20260107.1,<20260108.0a0]
  │  │  │  └─ dependencies of libabseil displayed above
  │  │  ├─ libarrow 23.0.1 [required: 23.0.1, hf605819_4_cpu]
  │  │  │  └─ dependencies of libarrow displayed above
  │  │  ├─ libarrow-acero 23.0.1 [required: 23.0.1, h635bf11_4_cpu]
  │  │  │  └─ dependencies of libarrow-acero displayed above
  │  │  ├─ libarrow-dataset 23.0.1 [required: 23.0.1, h635bf11_4_cpu]
  │  │  │  └─ dependencies of libarrow-dataset displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libprotobuf 6.33.5 [required: >=6.33.5,<6.33.6.0a0]
  │  │  │  └─ dependencies of libprotobuf displayed above
  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │     └─ dependencies of libstdcxx displayed above
  │  ├─ libparquet 23.0.1 [required: 23.0.1.*]
  │  │  └─ dependencies of libparquet displayed above
  │  ├─ pyarrow-core 23.0.1 [required: 23.0.1, *_1_*]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libarrow 23.0.1 [required: 23.0.1.*, *cpu]
  │  │  │  └─ dependencies of libarrow displayed above
  │  │  ├─ libarrow-compute 23.0.1 [required: 23.0.1.*, *cpu]
  │  │  │  └─ dependencies of libarrow-compute displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  └─ dependencies of libzlib displayed above
  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ python 3.13.15 [required: >=3.11]
  ├─ pytz 2026.6 [required: >=2016.10]
  │  └─ python 3.13.15 [required: any]
  ├─ s3fs 2026.9.0 [required: >=2023.4.0]
  │  ├─ aiobotocore 3.10.0 [required: >=2.19.0,<4.0.0]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ aiohttp 3.14.3 [required: >=3.14.0,<4.0.0]
  │  │  │  └─ dependencies of aiohttp displayed above
  │  │  ├─ aioitertools 0.13.0 [required: >=0.5.1,<1.0.0]
  │  │  │  ├─ python 3.13.15 [required: >=3.10]
  │  │  │  └─ typing_extensions 4.16.0 [required: >=4.0]
  │  │  │     └─ dependencies of typing_extensions displayed above
  │  │  ├─ botocore 1.43.117 [required: >=1.43.115,<1.43.118]
  │  │  │  ├─ jmespath 1.1.0 [required: >=0.7.1,<2.0.0]
  │  │  │  │  └─ python 3.13.15 [required: any]
  │  │  │  ├─ python 3.13.15 [required: >=3.10]
  │  │  │  ├─ python-dateutil 2.9.0.post0 [required: >=2.1,<3.0.0]
  │  │  │  │  └─ dependencies of python-dateutil displayed above
  │  │  │  └─ urllib3 2.8.0 [required: >=1.25.4,!=2.2.0,<3]
  │  │  │     └─ dependencies of urllib3 displayed above
  │  │  ├─ python-dateutil 2.9.0.post0 [required: >=2.1,<3.0.0]
  │  │  │  └─ dependencies of python-dateutil displayed above
  │  │  ├─ jmespath 1.1.0 [required: >=0.7.1,<2.0.0]
  │  │  │  └─ dependencies of jmespath displayed above
  │  │  ├─ multidict 6.7.1 [required: >=6.0.0,<8.0.0]
  │  │  │  └─ dependencies of multidict displayed above
  │  │  ├─ wrapt 2.5.0 [required: >=1.10.10,<3.0.0]
  │  │  │  └─ dependencies of wrapt displayed above
  │  │  └─ typing_extensions 4.16.0 [required: >=4.14.0,<5.0.0]
  │  │     └─ dependencies of typing_extensions displayed above
  │  ├─ aiohttp 3.14.3 [required: any]
  │  │  └─ dependencies of aiohttp displayed above
  │  ├─ fsspec 2026.9.0 [required: >=2026.9.0,<2026.9.1]
  │  │  └─ dependencies of fsspec displayed above
  │  └─ python 3.13.15 [required: >=3.11]
  ├─ scipy 1.18.1 [required: >=1.13]
  │  └─ dependencies of scipy displayed above
  ├─ sortedcontainers 2.4.0 [required: >=2.1.0]
  │  └─ python 3.13.15 [required: >=3.9]
  └─ uncompresspy 0.4.1 [required: >=0.4.0]
     └─ python 3.13.15 [required: >=3.10]
astroplan==0.10.1
  ├─ astropy-base 8.0.3 [required: >=4]
  │  └─ dependencies of astropy-base displayed above
  ├─ matplotlib-base 3.10.9 [required: any]
  │  └─ dependencies of matplotlib-base displayed above
  ├─ numpy 2.5.3 [required: >=1.17]
  │  └─ dependencies of numpy displayed above
  ├─ python 3.13.15 [required: >=3.9]
  ├─ pytz 2026.6 [required: any]
  │  └─ dependencies of pytz displayed above
  └─ six 1.17.0 [required: any]
     └─ dependencies of six displayed above
astroml==1.0.2.post1
  ├─ astropy-base 8.0.3 [required: >3]
  │  └─ dependencies of astropy-base displayed above
  ├─ matplotlib-base 3.10.9 [required: >=3]
  │  └─ dependencies of matplotlib-base displayed above
  ├─ numpy 2.5.3 [required: >=1.13]
  │  └─ dependencies of numpy displayed above
  ├─ python 3.13.15 [required: >=3.9]
  ├─ scikit-learn 1.9.1 [required: >=0.18]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ numpy 2.5.3 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ scipy 1.18.1 [required: >=1.10.0]
  │  │  └─ dependencies of scipy displayed above
  │  ├─ joblib 1.6.0 [required: >=1.4.0]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ cloudpickle 3.1.2 [required: >=3.0]
  │  │     └─ dependencies of cloudpickle displayed above
  │  ├─ threadpoolctl 3.7.0 [required: >=3.5.0]
  │  │  └─ python 3.13.15 [required: >=3.11]
  │  ├─ narwhals 2.26.0 [required: >=2.0.1]
  │  │  └─ dependencies of narwhals displayed above
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ _openmp_mutex 4.5 [required: >=4.5]
  │  │  └─ dependencies of _openmp_mutex displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  └─ scipy 1.18.1 [required: >=0.18]
     └─ dependencies of scipy displayed above
astroquery==0.4.12
  ├─ astropy-base 8.0.3 [required: >=5.0]
  │  └─ dependencies of astropy-base displayed above
  ├─ beautifulsoup4 4.15.0 [required: >=4.10]
  │  └─ dependencies of beautifulsoup4 displayed above
  ├─ html5lib 1.1 [required: >=0.999]
  │  └─ dependencies of html5lib displayed above
  ├─ keyring 25.7.0 [required: >=23.0]
  │  ├─ __linux [required: any]
  │  ├─ importlib-metadata 9.0.1 [required: >=4.11.4]
  │  │  └─ dependencies of importlib-metadata displayed above
  │  ├─ importlib_resources 7.1.0 [required: any]
  │  │  ├─ python 3.13.15 [required: >=3.10]
  │  │  └─ zipp 4.1.0 [required: >=3.1.0]
  │  │     └─ dependencies of zipp displayed above
  │  ├─ jaraco.classes 3.4.0 [required: any]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ more-itertools 11.2.1 [required: any]
  │  │     └─ python 3.13.15 [required: any]
  │  ├─ jaraco.context 6.1.2 [required: any]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ backports.tarfile 1.2.0 [required: any]
  │  │     ├─ python 3.13.15 [required: any]
  │  │     └─ backports 1.0 [required: any]
  │  │        └─ python 3.13.15 [required: >=3.9]
  │  ├─ jaraco.functools 4.6.0 [required: any]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ more-itertools 11.2.1 [required: any]
  │  │     └─ dependencies of more-itertools displayed above
  │  ├─ jeepney 0.9.0 [required: >=0.4.2]
  │  │  └─ python 3.13.15 [required: >=3.9]
  │  ├─ python 3.13.15 [required: >=3.10]
  │  └─ secretstorage 3.5.0 [required: >=3.2]
  │     ├─ __linux [required: any]
  │     ├─ cryptography 50.0.1 [required: >=2.0]
  │     │  ├─ python 3.13.15 [required: any]
  │     │  ├─ cffi 2.1.1 [required: >=2.0]
  │     │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  │  ├─ libffi 3.7.0 [required: >=3.7.0,<3.8.0a0]
  │     │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │     │  │  │     └─ dependencies of libgcc displayed above
  │     │  │  ├─ libgcc 16.2.0 [required: >=15]
  │     │  │  │  └─ dependencies of libgcc displayed above
  │     │  │  ├─ pycparser 3.0 [required: any]
  │     │  │  │  └─ python 3.13.15 [required: any]
  │     │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │     │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │     │  ├─ libgcc 16.2.0 [required: >=15]
  │     │  │  └─ dependencies of libgcc displayed above
  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  ├─ openssl 3.6.4 [required: >=3.5.8,<4.0a0]
  │     │  │  └─ dependencies of openssl displayed above
  │     │  ├─ _python_abi3_support 1.0 [required: 1.*]
  │     │  │  └─ dependencies of _python_abi3_support displayed above
  │     │  └─ cpython 3.13.15 [required: >=3.11]
  │     │     └─ dependencies of cpython displayed above
  │     ├─ dbus 1.16.2 [required: any]
  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  ├─ libgcc 16.2.0 [required: >=15]
  │     │  │  └─ dependencies of libgcc displayed above
  │     │  ├─ libstdcxx 16.2.0 [required: >=15]
  │     │  │  └─ dependencies of libstdcxx displayed above
  │     │  ├─ libexpat 2.8.5 [required: >=2.8.1,<3.0a0]
  │     │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  │  └─ libgcc 16.2.0 [required: >=15]
  │     │  │     └─ dependencies of libgcc displayed above
  │     │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │     │  │  └─ dependencies of libzlib displayed above
  │     │  └─ libglib 2.90.0 [required: >=2.88.3,<3.0a0]
  │     │     ├─ libgcc 16.2.0 [required: >=15]
  │     │     │  └─ dependencies of libgcc displayed above
  │     │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │     ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │     │     │  └─ dependencies of libiconv displayed above
  │     │     ├─ pcre2 10.47 [required: >=10.47,<10.48.0a0]
  │     │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │     │  ├─ bzip2 1.0.8 [required: >=1.0.8,<2.0a0]
  │     │     │  │  └─ dependencies of bzip2 displayed above
  │     │     │  ├─ libgcc 16.2.0 [required: >=15]
  │     │     │  │  └─ dependencies of libgcc displayed above
  │     │     │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │     │     │     └─ dependencies of libzlib displayed above
  │     │     ├─ libffi 3.7.0 [required: >=3.7.0,<3.8.0a0]
  │     │     │  └─ dependencies of libffi displayed above
  │     │     └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │     │        └─ dependencies of libzlib displayed above
  │     ├─ jeepney 0.9.0 [required: >=0.6]
  │     │  └─ dependencies of jeepney displayed above
  │     └─ python 3.13.15 [required: any]
  ├─ numpy 2.5.3 [required: >=1.22]
  │  └─ dependencies of numpy displayed above
  ├─ python 3.13.15 [required: >=3.11]
  ├─ pyvo 1.10.0 [required: >=1.5]
  │  ├─ astropy-base 8.0.3 [required: >=5]
  │  │  └─ dependencies of astropy-base displayed above
  │  ├─ python 3.13.15 [required: >=3.10]
  │  └─ requests 2.34.2 [required: any]
  │     └─ dependencies of requests displayed above
  └─ requests 2.34.2 [required: >=2.26]
     └─ dependencies of requests displayed above
photutils==3.1.1
  ├─ asdf 6.0.0 [required: >=3.3]
  │  ├─ asdf-standard 1.5.0 [required: >=1.1.0]
  │  │  └─ python 3.13.15 [required: >=3.10]
  │  ├─ attrs 26.1.0 [required: >=22.2.0]
  │  │  └─ dependencies of attrs displayed above
  │  ├─ importlib-metadata 9.0.1 [required: >=4.11.4]
  │  │  └─ dependencies of importlib-metadata displayed above
  │  ├─ jmespath 1.1.0 [required: >=0.6.2]
  │  │  └─ dependencies of jmespath displayed above
  │  ├─ numpy 2.5.3 [required: >=1.22]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ packaging 26.3 [required: >=19.0]
  │  │  └─ dependencies of packaging displayed above
  │  ├─ python 3.13.15 [required: >=3.11]
  │  ├─ pyyaml 6.0.3 [required: >=6.0]
  │  │  └─ dependencies of pyyaml displayed above
  │  ├─ semantic_version 2.10.0 [required: >=2.8]
  │  │  └─ python 3.13.15 [required: >=2.7]
  │  └─ typing-extensions 4.16.0 [required: >=4.16]
  │     └─ dependencies of typing-extensions displayed above
  ├─ asdf-astropy 0.12.0 [required: >=0.10]
  │  ├─ asdf 6.0.0 [required: >=3.3.0]
  │  │  └─ dependencies of asdf displayed above
  │  ├─ asdf-coordinates-schemas 0.5.1 [required: >=0.4]
  │  │  ├─ asdf 6.0.0 [required: >=2.12.1]
  │  │  │  └─ dependencies of asdf displayed above
  │  │  ├─ asdf-standard 1.5.0 [required: >=1.1.0]
  │  │  │  └─ dependencies of asdf-standard displayed above
  │  │  └─ python 3.13.15 [required: >=3.10]
  │  ├─ asdf-standard 1.5.0 [required: >=1.1.0]
  │  │  └─ dependencies of asdf-standard displayed above
  │  ├─ asdf-transform-schemas 0.6.0 [required: >=0.6]
  │  │  ├─ asdf-standard 1.5.0 [required: >=1.1.0]
  │  │  │  └─ dependencies of asdf-standard displayed above
  │  │  └─ python 3.13.15 [required: >=3.9]
  │  ├─ astropy-base 8.0.3 [required: >=5.3.0]
  │  │  └─ dependencies of astropy-base displayed above
  │  ├─ numpy 2.5.3 [required: >=1.26]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ packaging 26.3 [required: >=19]
  │  │  └─ dependencies of packaging displayed above
  │  └─ python 3.13.15 [required: >=3.11]
  ├─ bottleneck 1.6.0 [required: >=1.4]
  │  └─ dependencies of bottleneck displayed above
  ├─ gwcs 1.0.4 [required: >=0.22]
  │  ├─ asdf 6.0.0 [required: >=4.0.0]
  │  │  └─ dependencies of asdf displayed above
  │  ├─ asdf-astropy 0.12.0 [required: >=0.8.0]
  │  │  └─ dependencies of asdf-astropy displayed above
  │  ├─ asdf-wcs-schemas 0.5.0 [required: >=0.5.0]
  │  │  ├─ asdf-coordinates-schemas 0.5.1 [required: >=0.4.0]
  │  │  │  └─ dependencies of asdf-coordinates-schemas displayed above
  │  │  ├─ asdf-standard 1.5.0 [required: >=1.1.0]
  │  │  │  └─ dependencies of asdf-standard displayed above
  │  │  ├─ asdf-transform-schemas 0.6.0 [required: >=0.6.0]
  │  │  │  └─ dependencies of asdf-transform-schemas displayed above
  │  │  └─ python 3.13.15 [required: >=3.9]
  │  ├─ astropy-base 8.0.3 [required: >=7.0]
  │  │  └─ dependencies of astropy-base displayed above
  │  ├─ numpy 2.5.3 [required: >=2.0]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ python 3.13.15 [required: >=3.12]
  │  ├─ scipy 1.18.1 [required: >=1.14.1]
  │  │  └─ dependencies of scipy displayed above
  │  └─ setuptools 84.0.0 [required: any]
  │     └─ dependencies of setuptools displayed above
  ├─ matplotlib-base 3.10.9 [required: >=3.10]
  │  └─ dependencies of matplotlib-base displayed above
  ├─ photutils-base 3.1.1 [required: >=3.1.1,<3.1.2.0a0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ astropy-base 8.0.3 [required: >=7.0]
  │  │  └─ dependencies of astropy-base displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ numpy 2.5.3 [required: >=2.0]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  └─ scipy 1.18.1 [required: >=1.15]
  │     └─ dependencies of scipy displayed above
  ├─ python 3.13.15 [required: >=3.12]
  ├─ rasterio 1.4.4 [required: >=1.4]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ affine 3.0.1 [required: any]
  │  │  ├─ attrs 26.1.0 [required: >=21.3.0]
  │  │  │  └─ dependencies of attrs displayed above
  │  │  └─ python 3.13.15 [required: >=3.10]
  │  ├─ attrs 26.1.0 [required: any]
  │  │  └─ dependencies of attrs displayed above
  │  ├─ certifi 2026.7.22 [required: any]
  │  │  └─ dependencies of certifi displayed above
  │  ├─ click 8.5.0 [required: >=4,!=8.2.*]
  │  │  └─ dependencies of click displayed above
  │  ├─ click-plugins 1.1.1.2 [required: any]
  │  │  ├─ click 8.5.0 [required: >=4.0]
  │  │  │  └─ dependencies of click displayed above
  │  │  └─ python 3.13.15 [required: >=3.9]
  │  ├─ cligj 0.7.2 [required: >=0.5]
  │  │  ├─ click 8.5.0 [required: >=4.0]
  │  │  │  └─ dependencies of click displayed above
  │  │  └─ python 3.13.15 [required: >=3.9,<4.0]
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libgdal-core 3.10.3 [required: >=3.10.3,<3.11.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ blosc 1.21.6 [required: >=1.21.6,<2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  ├─ lz4-c 1.10.0 [required: >=1.10.0,<1.11.0a0]
  │  │  │  │  └─ dependencies of lz4-c displayed above
  │  │  │  ├─ snappy 1.2.2 [required: >=1.2.1,<1.3.0a0]
  │  │  │  │  └─ dependencies of snappy displayed above
  │  │  │  └─ zstd 1.5.7 [required: >=1.5.6,<1.6.0a0]
  │  │  │     └─ dependencies of zstd displayed above
  │  │  ├─ geos 3.14.1 [required: >=3.14.1,<3.14.2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  ├─ geotiff 1.7.4 [required: >=1.7.4,<1.8.0a0]
  │  │  │  ├─ proj 9.7.1 [required: >=9.7.0,<9.8.0a0]
  │  │  │  │  ├─ sqlite 3.53.4 [required: any]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ libsqlite 3.53.4 [required: 3.53.4, h0737f62_102]
  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  │     └─ dependencies of libzlib displayed above
  │  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  │  ├─ ncurses 6.6 [required: >=6.6,<7.0a0]
  │  │  │  │  │  │  └─ dependencies of ncurses displayed above
  │  │  │  │  │  └─ readline 8.3 [required: >=8.3,<9.0a0]
  │  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │  │  │     └─ ncurses 6.6 [required: >=6.6,<7.0a0]
  │  │  │  │  │        └─ dependencies of ncurses displayed above
  │  │  │  │  ├─ libtiff 4.7.2 [required: >=4.7.1,<4.8.0a0]
  │  │  │  │  │  └─ dependencies of libtiff displayed above
  │  │  │  │  ├─ libcurl 8.18.0 [required: >=8.18.0,<9.0a0]
  │  │  │  │  │  └─ dependencies of libcurl displayed above
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  └─ libsqlite 3.53.4 [required: >=3.51.2,<4.0a0]
  │  │  │  │     └─ dependencies of libsqlite displayed above
  │  │  │  ├─ zlib 1.3.2 [required: any]
  │  │  │  │  └─ dependencies of zlib displayed above
  │  │  │  ├─ libjpeg-turbo 3.2.0 [required: >=3.1.0,<4.0a0]
  │  │  │  │  └─ dependencies of libjpeg-turbo displayed above
  │  │  │  ├─ libtiff 4.7.2 [required: >=4.7.0,<4.8.0a0]
  │  │  │  │  └─ dependencies of libtiff displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │     └─ dependencies of libzlib displayed above
  │  │  ├─ giflib 5.2.2 [required: >=5.2.2,<5.3.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │     └─ dependencies of libgcc displayed above
  │  │  ├─ json-c 0.18 [required: >=0.18,<0.19.0a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ lerc 4.2.0 [required: >=4.0.0,<5.0a0]
  │  │  │  └─ dependencies of lerc displayed above
  │  │  ├─ libarchive 3.8.9 [required: >=3.8.2,<3.9.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ bzip2 1.0.8 [required: >=1.0.8,<2.0a0]
  │  │  │  │  └─ dependencies of bzip2 displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ liblzma 5.8.3 [required: >=5.8.3,<6.0a0]
  │  │  │  │  └─ dependencies of liblzma displayed above
  │  │  │  ├─ libxml2 2.15.1 [required: any]
  │  │  │  │  └─ dependencies of libxml2 displayed above
  │  │  │  ├─ libxml2-16 2.15.1 [required: >=2.14.6]
  │  │  │  │  └─ dependencies of libxml2-16 displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  ├─ lz4-c 1.10.0 [required: >=1.10.0,<1.11.0a0]
  │  │  │  │  └─ dependencies of lz4-c displayed above
  │  │  │  ├─ lzo 2.10 [required: >=2.10,<3.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  ├─ openssl 3.6.4 [required: >=3.5.7,<4.0a0]
  │  │  │  │  └─ dependencies of openssl displayed above
  │  │  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │     └─ dependencies of zstd displayed above
  │  │  ├─ libcurl 8.18.0 [required: >=8.17.0,<9.0a0]
  │  │  │  └─ dependencies of libcurl displayed above
  │  │  ├─ libdeflate 1.25 [required: >=1.25,<1.26.0a0]
  │  │  │  └─ dependencies of libdeflate displayed above
  │  │  ├─ libexpat 2.8.5 [required: >=2.7.3,<3.0a0]
  │  │  │  └─ dependencies of libexpat displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  │  └─ dependencies of libiconv displayed above
  │  │  ├─ libjpeg-turbo 3.2.0 [required: >=3.1.2,<4.0a0]
  │  │  │  └─ dependencies of libjpeg-turbo displayed above
  │  │  ├─ libkml 1.3.0 [required: >=1.3.0,<1.4.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libexpat 2.8.5 [required: >=2.7.5,<3.0a0]
  │  │  │  │  └─ dependencies of libexpat displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  └─ uriparser 0.9.9 [required: >=0.9.8,<1.0a0]
  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │     └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │        └─ dependencies of libstdcxx displayed above
  │  │  ├─ liblzma 5.8.3 [required: >=5.8.1,<6.0a0]
  │  │  │  └─ dependencies of liblzma displayed above
  │  │  ├─ libpng 1.6.58 [required: >=1.6.50,<1.7.0a0]
  │  │  │  └─ dependencies of libpng displayed above
  │  │  ├─ libspatialite 5.1.0 [required: >=5.1.0,<5.2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ freexl 2.0.0 [required: >=2.0.0,<3.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libexpat 2.8.5 [required: >=2.8.1,<3.0a0]
  │  │  │  │  │  └─ dependencies of libexpat displayed above
  │  │  │  │  ├─ minizip 4.2.2 [required: >=4.2.2,<5.0a0]
  │  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │  │  │  │  └─ dependencies of zstd displayed above
  │  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  │  │  │  │  └─ dependencies of libiconv displayed above
  │  │  │  │  │  ├─ bzip2 1.0.8 [required: >=1.0.8,<2.0a0]
  │  │  │  │  │  │  └─ dependencies of bzip2 displayed above
  │  │  │  │  │  ├─ openssl 3.6.4 [required: >=3.5.8,<4.0a0]
  │  │  │  │  │  │  └─ dependencies of openssl displayed above
  │  │  │  │  │  └─ liblzma 5.8.3 [required: >=5.8.3,<6.0a0]
  │  │  │  │  │     └─ dependencies of liblzma displayed above
  │  │  │  │  └─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  │  │     └─ dependencies of libiconv displayed above
  │  │  │  ├─ geos 3.14.1 [required: >=3.14.1,<3.14.2.0a0]
  │  │  │  │  └─ dependencies of geos displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ librttopo 1.1.0 [required: >=1.1.0,<1.2.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ geos 3.14.1 [required: >=3.14.1,<3.14.2.0a0]
  │  │  │  │  │  └─ dependencies of geos displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libsqlite 3.53.4 [required: >=3.50.4,<4.0a0]
  │  │  │  │  └─ dependencies of libsqlite displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libxml2 2.15.1 [required: any]
  │  │  │  │  └─ dependencies of libxml2 displayed above
  │  │  │  ├─ libxml2-16 2.15.1 [required: >=2.14.6]
  │  │  │  │  └─ dependencies of libxml2-16 displayed above
  │  │  │  ├─ libxml2-devel 2.15.1 [required: any]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ icu 75.1 [required: >=75.1,<76.0a0]
  │  │  │  │  │  └─ dependencies of icu displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  │  │  │  └─ dependencies of libiconv displayed above
  │  │  │  │  ├─ liblzma 5.8.3 [required: >=5.8.1,<6.0a0]
  │  │  │  │  │  └─ dependencies of liblzma displayed above
  │  │  │  │  ├─ libxml2 2.15.1 [required: 2.15.1, h26afc86_0]
  │  │  │  │  │  └─ dependencies of libxml2 displayed above
  │  │  │  │  ├─ libxml2-16 2.15.1 [required: 2.15.1, ha9997c6_0]
  │  │  │  │  │  └─ dependencies of libxml2-16 displayed above
  │  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │     └─ dependencies of libzlib displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  ├─ proj 9.7.1 [required: >=9.7.0,<9.8.0a0]
  │  │  │  │  └─ dependencies of proj displayed above
  │  │  │  ├─ sqlite 3.53.4 [required: any]
  │  │  │  │  └─ dependencies of sqlite displayed above
  │  │  │  └─ zlib 1.3.2 [required: any]
  │  │  │     └─ dependencies of zlib displayed above
  │  │  ├─ libsqlite 3.53.4 [required: >=3.51.0,<4.0a0]
  │  │  │  └─ dependencies of libsqlite displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libtiff 4.7.2 [required: >=4.7.1,<4.8.0a0]
  │  │  │  └─ dependencies of libtiff displayed above
  │  │  ├─ libwebp-base 1.6.0 [required: >=1.6.0,<2.0a0]
  │  │  │  └─ dependencies of libwebp-base displayed above
  │  │  ├─ libxml2 2.15.1 [required: any]
  │  │  │  └─ dependencies of libxml2 displayed above
  │  │  ├─ libxml2-16 2.15.1 [required: >=2.14.6]
  │  │  │  └─ dependencies of libxml2-16 displayed above
  │  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  └─ dependencies of libzlib displayed above
  │  │  ├─ lz4-c 1.10.0 [required: >=1.10.0,<1.11.0a0]
  │  │  │  └─ dependencies of lz4-c displayed above
  │  │  ├─ openssl 3.6.4 [required: >=3.5.4,<4.0a0]
  │  │  │  └─ dependencies of openssl displayed above
  │  │  ├─ pcre2 10.47 [required: >=10.47,<10.48.0a0]
  │  │  │  └─ dependencies of pcre2 displayed above
  │  │  ├─ proj 9.7.1 [required: >=9.7.0,<9.8.0a0]
  │  │  │  └─ dependencies of proj displayed above
  │  │  ├─ xerces-c 3.3.0 [required: >=3.3.0,<3.4.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ icu 75.1 [required: >=75.1,<76.0a0]
  │  │  │  │  └─ dependencies of icu displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libnsl 2.0.1 [required: >=2.0.1,<2.1.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=13]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  └─ libstdcxx 16.2.0 [required: >=13]
  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │     └─ dependencies of zstd displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ numpy 2.5.3 [required: >=1.23,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ proj 9.7.1 [required: >=9.7.1,<9.8.0a0]
  │  │  └─ dependencies of proj displayed above
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ setuptools 84.0.0 [required: >=0.9.8]
  │  │  └─ dependencies of setuptools displayed above
  │  └─ snuggs 1.4.7 [required: >=1.4.1]
  │     ├─ numpy 2.5.3 [required: any]
  │     │  └─ dependencies of numpy displayed above
  │     ├─ pyparsing 3.3.3 [required: >=2.1.6]
  │     │  └─ dependencies of pyparsing displayed above
  │     └─ python 3.13.15 [required: >=3.9]
  ├─ regions 0.13 [required: >=0.10]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ astropy-base 8.0.3 [required: >=7.0]
  │  │  └─ dependencies of astropy-base displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ matplotlib-base 3.10.9 [required: >=3.10]
  │  │  └─ dependencies of matplotlib-base displayed above
  │  ├─ numpy 2.5.3 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ shapely 2.2.0 [required: >=2.1]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ numpy 2.5.3 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  └─ geos 3.14.1 [required: >=3.14.1,<3.14.2.0a0]
  │     └─ dependencies of geos displayed above
  └─ tqdm 4.70.1 [required: >=4.67]
     ├─ python 3.13.15 [required: any]
     └─ __unix [required: any]
spacy==3.8.21
  ├─ python 3.13.15 [required: any]
  ├─ spacy-legacy 3.0.12 [required: >=3.0.11,<3.1.0]
  │  └─ python 3.13.15 [required: >=3.6]
  ├─ spacy-loggers 1.0.5 [required: >=1.0.0,<2.0.0]
  │  └─ python 3.13.15 [required: >=3.6]
  ├─ murmurhash 1.0.16 [required: >=0.28.0,<1.1.0]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ confection 1.3.4 [required: >=1.3.4,<2.0.0]
  │  └─ python 3.13.15 [required: any]
  ├─ cymem 2.0.16 [required: >=2.0.2,<2.1.0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ preshed 3.0.16 [required: >=3.0.2,<3.1.0,!=3.0.14]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ cymem 2.0.16 [required: >=2.0.2,<2.1.0]
  │  │  └─ dependencies of cymem displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ murmurhash 1.0.16 [required: >=0.28.0,<1.1.0]
  │  │  └─ dependencies of murmurhash displayed above
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ thinc 10.0.0 [required: >=8.3.12,!=9.*,<10.1.0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ catalogue 2.0.10 [required: >=2.0.4,<2.1.0]
  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ confection 1.3.4 [required: >=1.3.2,<2.0.0]
  │  │  └─ dependencies of confection displayed above
  │  ├─ cymem 2.0.16 [required: >=2.0.2,<2.1.0]
  │  │  └─ dependencies of cymem displayed above
  │  ├─ cython-blis 1.3.3 [required: >=1.3.0,<1.4.0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ numpy 2.5.3 [required: >=1.23,<3]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ murmurhash 1.0.16 [required: >=1.0.2,<1.1.0]
  │  │  └─ dependencies of murmurhash displayed above
  │  ├─ numpy 2.5.3 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ packaging 26.3 [required: >=20.0]
  │  │  └─ dependencies of packaging displayed above
  │  ├─ preshed 3.0.16 [required: >=3.0.2,<3.1.0]
  │  │  └─ dependencies of preshed displayed above
  │  ├─ pydantic 2.13.5 [required: >=2.0.0,<3.0.0]
  │  │  └─ dependencies of pydantic displayed above
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ setuptools 84.0.0 [required: any]
  │  │  └─ dependencies of setuptools displayed above
  │  ├─ srsly 2.5.5 [required: >=2.4.0,<3.1.0]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ catalogue 2.0.10 [required: >=2.0.3,<2.1.0]
  │  │  │  └─ dependencies of catalogue displayed above
  │  │  ├─ cloudpickle 3.1.2 [required: >=2.2.0]
  │  │  │  └─ dependencies of cloudpickle displayed above
  │  │  ├─ msgpack-python 1.2.2 [required: >=1.1]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  ├─ ruamel.yaml 0.19.1 [required: >=0.18.16]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  └─ ruamel.yaml.clib 0.2.15 [required: >=0.2.15]
  │  │  │     ├─ python 3.13.15 [required: any]
  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │     └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  └─ ujson 6.1.0 [required: >=1.35]
  │  │     ├─ python 3.13.15 [required: any]
  │  │     ├─ libstdcxx 16.2.0 [required: >=15]
  │  │     │  └─ dependencies of libstdcxx displayed above
  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │     │  └─ dependencies of libgcc displayed above
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  └─ wasabi 1.1.3 [required: >=0.8.1,<1.2.0]
  │     └─ python 3.13.15 [required: >=3.9]
  ├─ wasabi 1.1.3 [required: >=0.9.1,<1.2.0]
  │  └─ dependencies of wasabi displayed above
  ├─ srsly 2.5.5 [required: >=2.5.3,<3.0.0]
  │  └─ dependencies of srsly displayed above
  ├─ catalogue 2.0.10 [required: >=2.0.6,<2.1.0]
  │  └─ dependencies of catalogue displayed above
  ├─ typer 0.29.3 [required: >=0.3.0,<1.0.0]
  │  ├─ annotated-doc 0.0.7 [required: >=0.0.2]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ colorama 0.4.6 [required: any]
  │  │  └─ python 3.13.15 [required: >=3.9]
  │  ├─ pydantic 2.13.5 [required: >=2.5.3]
  │  │  └─ dependencies of pydantic displayed above
  │  ├─ python 3.13.15 [required: any]
  │  ├─ rich 15.0.0 [required: >=13.8.0]
  │  │  ├─ markdown-it-py 4.3.0 [required: >=2.2.0]
  │  │  │  ├─ mdurl 0.1.2 [required: >=0.1,<1]
  │  │  │  │  └─ python 3.13.15 [required: >=3.9]
  │  │  │  └─ python 3.13.15 [required: >=3.10]
  │  │  ├─ pygments 2.21.0 [required: >=2.13.0,<3.0.0]
  │  │  │  └─ dependencies of pygments displayed above
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ typing_extensions 4.16.0 [required: >=4.0.0,<5.0.0]
  │  │     └─ dependencies of typing_extensions displayed above
  │  └─ shellingham 1.5.4 [required: >=1.3.0]
  │     └─ python 3.13.15 [required: >=3.10]
  ├─ click 8.5.0 [required: >=8.2.1,<9.0.0]
  │  └─ dependencies of click displayed above
  ├─ weasel 1.1.0 [required: >=1.0.1,<2.0.0]
  │  ├─ click 8.5.0 [required: >=8.0.0,<9.0.0]
  │  │  └─ dependencies of click displayed above
  │  ├─ python 3.13.15 [required: any]
  │  ├─ cloudpathlib 0.26.0 [required: >=0.7.0]
  │  │  ├─ python 3.13.15 [required: >=3.11]
  │  │  └─ typing_extensions 4.16.0 [required: any]
  │  │     └─ dependencies of typing_extensions displayed above
  │  ├─ confection 1.3.4 [required: >=1.3.4,<2.0.0]
  │  │  └─ dependencies of confection displayed above
  │  ├─ smart-open 10.0.4 [required: >=5.2.1]
  │  │  └─ smart_open 10.0.4 [required: ==10.0.4, pyh5ded981_0]
  │  │     ├─ python 3.13.15 [required: any]
  │  │     └─ wrapt 2.5.0 [required: any]
  │  │        └─ dependencies of wrapt displayed above
  │  ├─ srsly 2.5.5 [required: >=2.4.3]
  │  │  └─ dependencies of srsly displayed above
  │  ├─ typer 0.29.3 [required: >=0.3.0]
  │  │  └─ dependencies of typer displayed above
  │  ├─ typer-slim 0.24.0 [required: >=0.3.0,<1.0.0]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ typer 0.29.3 [required: >=0.23.0]
  │  │     └─ dependencies of typer displayed above
  │  ├─ wasabi 1.1.3 [required: >=0.9.1]
  │  │  └─ dependencies of wasabi displayed above
  │  ├─ httpx 0.28.1 [required: >=0.24.0]
  │  │  ├─ anyio 4.15.1 [required: any]
  │  │  │  ├─ idna 3.20 [required: >=2.8]
  │  │  │  │  └─ dependencies of idna displayed above
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  └─ typing_extensions 4.16.0 [required: >=4.16.0]
  │  │  │     └─ dependencies of typing_extensions displayed above
  │  │  ├─ certifi 2026.7.22 [required: any]
  │  │  │  └─ dependencies of certifi displayed above
  │  │  ├─ httpcore 1.0.9 [required: 1.*]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  ├─ h11 0.16.0 [required: >=0.16]
  │  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  │  └─ typing_extensions 4.16.0 [required: any]
  │  │  │  │     └─ dependencies of typing_extensions displayed above
  │  │  │  ├─ h2 4.4.1 [required: >=3,<5]
  │  │  │  │  └─ dependencies of h2 displayed above
  │  │  │  ├─ sniffio 1.3.1 [required: 1.*]
  │  │  │  │  └─ python 3.13.15 [required: >=3.10]
  │  │  │  ├─ anyio 4.15.1 [required: >=4.0,<5.0]
  │  │  │  │  └─ dependencies of anyio displayed above
  │  │  │  └─ certifi 2026.7.22 [required: any]
  │  │  │     └─ dependencies of certifi displayed above
  │  │  ├─ idna 3.20 [required: any]
  │  │  │  └─ dependencies of idna displayed above
  │  │  └─ python 3.13.15 [required: >=3.9]
  │  ├─ httpx2 2.18.1 [required: >=2.1.0]
  │  │  ├─ httpcore2 2.18.1 [required: ==2.18.1, pyh5ded981_0]
  │  │  │  ├─ h11 0.16.0 [required: >=0.16]
  │  │  │  │  └─ dependencies of h11 displayed above
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  └─ truststore 0.10.4 [required: >=0.10]
  │  │  │     └─ python 3.13.15 [required: any]
  │  │  ├─ anyio 4.15.1 [required: >=4.10]
  │  │  │  └─ dependencies of anyio displayed above
  │  │  ├─ idna 3.20 [required: >=3.18]
  │  │  │  └─ dependencies of idna displayed above
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ truststore 0.10.4 [required: >=0.10]
  │  │  │  └─ dependencies of truststore displayed above
  │  │  └─ typing_extensions 4.16.0 [required: >=4.5.0]
  │  │     └─ dependencies of typing_extensions displayed above
  │  ├─ packaging 26.3 [required: >=20.0]
  │  │  └─ dependencies of packaging displayed above
  │  ├─ pydantic 2.13.5 [required: >=2.0.0]
  │  │  └─ dependencies of pydantic displayed above
  │  └─ requests 2.34.2 [required: >=2.13.0,<3.0.0]
  │     └─ dependencies of requests displayed above
  ├─ tqdm 4.70.1 [required: >=4.38.0,<5.0.0]
  │  └─ dependencies of tqdm displayed above
  ├─ requests 2.34.2 [required: >=2.13.0,<3.0.0]
  │  └─ dependencies of requests displayed above
  ├─ pydantic 2.13.5 [required: >=2.0.0,<3.0.0]
  │  └─ dependencies of pydantic displayed above
  ├─ jinja2 3.1.6 [required: any]
  │  └─ dependencies of jinja2 displayed above
  ├─ setuptools 84.0.0 [required: any]
  │  └─ dependencies of setuptools displayed above
  ├─ packaging 26.3 [required: >=20.0]
  │  └─ dependencies of packaging displayed above
  ├─ libstdcxx 16.2.0 [required: >=15]
  │  └─ dependencies of libstdcxx displayed above
  ├─ libgcc 16.2.0 [required: >=15]
  │  └─ dependencies of libgcc displayed above
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  └─ numpy 2.5.3 [required: >=1.25,<3]
     └─ dependencies of numpy displayed above
ccdproc==2.5.1
  ├─ astropy-base 8.0.3 [required: >=5.0.1]
  │  └─ dependencies of astropy-base displayed above
  ├─ astroscrappy 1.2.0 [required: >=1.1.0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ astropy-base 8.0.3 [required: any]
  │  │  └─ dependencies of astropy-base displayed above
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ numpy 2.5.3 [required: >=1.23,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ numpy 2.5.3 [required: >=1.24]
  │  └─ dependencies of numpy displayed above
  ├─ python 3.13.15 [required: >=3.9]
  ├─ reproject 0.21.0 [required: >=0.7]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ astropy-base 8.0.3 [required: >=5.0]
  │  │  └─ dependencies of astropy-base displayed above
  │  ├─ astropy-healpix 2.0.1 [required: >=1.0]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ astropy-base 8.0.3 [required: >=6.1]
  │  │  │  └─ dependencies of astropy-base displayed above
  │  │  ├─ numpy 2.5.3 [required: >=1.25,<3]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ dask 2026.8.0 [required: >=2024.4.1]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ dask-core 2026.8.0 [required: >=2026.8.0,<2026.8.1.0a0]
  │  │  │  └─ dependencies of dask-core displayed above
  │  │  ├─ distributed 2026.8.0 [required: >=2026.8.0,<2026.8.1.0a0]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  ├─ click 8.5.0 [required: >=8.0]
  │  │  │  │  └─ dependencies of click displayed above
  │  │  │  ├─ cloudpickle 3.1.2 [required: >=3.0.0]
  │  │  │  │  └─ dependencies of cloudpickle displayed above
  │  │  │  ├─ cytoolz 1.1.0 [required: >=0.12.0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  │  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  │  │  └─ toolz 1.1.0 [required: >=0.10.0]
  │  │  │  │     └─ dependencies of toolz displayed above
  │  │  │  ├─ dask-core 2026.8.0 [required: >=2026.8.0,<2026.8.1.0a0]
  │  │  │  │  └─ dependencies of dask-core displayed above
  │  │  │  ├─ jinja2 3.1.6 [required: >=2.10.3]
  │  │  │  │  └─ dependencies of jinja2 displayed above
  │  │  │  ├─ locket 1.0.0 [required: >=1.0.0]
  │  │  │  │  └─ dependencies of locket displayed above
  │  │  │  ├─ msgpack-python 1.2.2 [required: >=1.0.2]
  │  │  │  │  └─ dependencies of msgpack-python displayed above
  │  │  │  ├─ packaging 26.3 [required: >=20.0]
  │  │  │  │  └─ dependencies of packaging displayed above
  │  │  │  ├─ psutil 7.2.2 [required: >=5.8.0]
  │  │  │  │  └─ dependencies of psutil displayed above
  │  │  │  ├─ pyyaml 6.0.3 [required: >=5.4.1]
  │  │  │  │  └─ dependencies of pyyaml displayed above
  │  │  │  ├─ sortedcontainers 2.4.0 [required: >=2.0.5]
  │  │  │  │  └─ dependencies of sortedcontainers displayed above
  │  │  │  ├─ tblib 3.2.2 [required: >=1.6.0]
  │  │  │  │  └─ python 3.13.15 [required: any]
  │  │  │  ├─ toolz 1.1.0 [required: >=0.12.0]
  │  │  │  │  └─ dependencies of toolz displayed above
  │  │  │  ├─ tornado 6.5.10 [required: >=6.2.0]
  │  │  │  │  └─ dependencies of tornado displayed above
  │  │  │  └─ zict 3.0.0 [required: >=3.0.0]
  │  │  │     └─ python 3.13.15 [required: >=3.9]
  │  │  ├─ cytoolz 1.1.0 [required: >=0.11.2]
  │  │  │  └─ dependencies of cytoolz displayed above
  │  │  ├─ lz4 4.4.5 [required: >=4.3.2]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  ├─ lz4-c 1.10.0 [required: >=1.10.0,<1.11.0a0]
  │  │  │  │  └─ dependencies of lz4-c displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  ├─ numpy 2.5.3 [required: >=1.26]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ pandas 3.0.6 [required: >=2.0]
  │  │  │  └─ dependencies of pandas displayed above
  │  │  ├─ bokeh 3.10.0 [required: >=3.1.0]
  │  │  │  ├─ contourpy 1.4.0 [required: >=1.2]
  │  │  │  │  └─ dependencies of contourpy displayed above
  │  │  │  ├─ jinja2 3.1.6 [required: >=2.9]
  │  │  │  │  └─ dependencies of jinja2 displayed above
  │  │  │  ├─ narwhals 2.26.0 [required: >=1.13]
  │  │  │  │  └─ dependencies of narwhals displayed above
  │  │  │  ├─ numpy 2.5.3 [required: >=1.16]
  │  │  │  │  └─ dependencies of numpy displayed above
  │  │  │  ├─ packaging 26.3 [required: >=16.8]
  │  │  │  │  └─ dependencies of packaging displayed above
  │  │  │  ├─ pillow 12.3.0 [required: >=7.1.0]
  │  │  │  │  └─ dependencies of pillow displayed above
  │  │  │  ├─ python 3.13.15 [required: >=3.12]
  │  │  │  ├─ pyyaml 6.0.3 [required: >=3.10]
  │  │  │  │  └─ dependencies of pyyaml displayed above
  │  │  │  ├─ tornado 6.5.10 [required: >=6.2]
  │  │  │  │  └─ dependencies of tornado displayed above
  │  │  │  └─ xyzservices 2026.9.1 [required: >=2021.09.1]
  │  │  │     └─ python 3.13.15 [required: >=3.9]
  │  │  ├─ jinja2 3.1.6 [required: >=2.10.3]
  │  │  │  └─ dependencies of jinja2 displayed above
  │  │  └─ pyarrow 23.0.1 [required: >=16.0]
  │  │     └─ dependencies of pyarrow displayed above
  │  ├─ dask-image 2026.5.0 [required: >=2025.11.0]
  │  │  ├─ dask-core 2026.8.0 [required: >=2024.4.1]
  │  │  │  └─ dependencies of dask-core displayed above
  │  │  ├─ numpy 2.5.3 [required: >=1.18]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ pims 0.7 [required: >=0.4.1]
  │  │  │  ├─ imageio 2.37.4 [required: any]
  │  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  │  ├─ numpy 2.5.3 [required: any]
  │  │  │  │  │  └─ dependencies of numpy displayed above
  │  │  │  │  └─ pillow 12.3.0 [required: >=8.3.2]
  │  │  │  │     └─ dependencies of pillow displayed above
  │  │  │  ├─ jinja2 3.1.6 [required: any]
  │  │  │  │  └─ dependencies of jinja2 displayed above
  │  │  │  ├─ numpy 2.5.3 [required: >=1.19]
  │  │  │  │  └─ dependencies of numpy displayed above
  │  │  │  ├─ packaging 26.3 [required: any]
  │  │  │  │  └─ dependencies of packaging displayed above
  │  │  │  ├─ pillow 12.3.0 [required: any]
  │  │  │  │  └─ dependencies of pillow displayed above
  │  │  │  ├─ python 3.13.15 [required: >=3.9]
  │  │  │  ├─ slicerator 1.1.0 [required: >=1.1.0]
  │  │  │  │  └─ python 3.13.15 [required: >=3.9]
  │  │  │  └─ tifffile 2026.9.20 [required: any]
  │  │  │     ├─ python 3.13.15 [required: any]
  │  │  │     └─ numpy 2.5.3 [required: >=2.1]
  │  │  │        └─ dependencies of numpy displayed above
  │  │  ├─ python 3.13.15 [required: >=3.10]
  │  │  ├─ scipy 1.18.1 [required: >=1.7.0]
  │  │  │  └─ dependencies of scipy displayed above
  │  │  └─ tifffile 2026.9.20 [required: >=2020.10.1]
  │  │     └─ dependencies of tifffile displayed above
  │  ├─ fsspec 2026.9.0 [required: >=2021.9]
  │  │  └─ dependencies of fsspec displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ numpy 2.5.3 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ pillow 12.3.0 [required: >=10.0]
  │  │  └─ dependencies of pillow displayed above
  │  ├─ pyavm 0.9.10 [required: >=0.9.6]
  │  │  └─ python 3.13.15 [required: >=3.11]
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ scipy 1.18.1 [required: >=1.9]
  │  │  └─ dependencies of scipy displayed above
  │  ├─ shapely 2.2.0 [required: any]
  │  │  └─ dependencies of shapely displayed above
  │  └─ zarr 3.4.2 [required: >=2.17.0]
  │     ├─ python 3.13.15 [required: any]
  │     ├─ packaging 26.3 [required: >=22.0]
  │     │  └─ dependencies of packaging displayed above
  │     ├─ numpy 2.5.3 [required: >=2]
  │     │  └─ dependencies of numpy displayed above
  │     ├─ numcodecs 0.17.1 [required: >=0.16.6,!=0.17.0]
  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  ├─ libgcc 16.2.0 [required: >=15]
  │     │  │  └─ dependencies of libgcc displayed above
  │     │  ├─ msgpack-python 1.2.2 [required: any]
  │     │  │  └─ dependencies of msgpack-python displayed above
  │     │  ├─ numpy 2.5.3 [required: >=2.0]
  │     │  │  └─ dependencies of numpy displayed above
  │     │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │     │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │     │  └─ typing_extensions 4.16.0 [required: any]
  │     │     └─ dependencies of typing_extensions displayed above
  │     ├─ typing_extensions 4.16.0 [required: >=4.14]
  │     │  └─ dependencies of typing_extensions displayed above
  │     ├─ donfig 0.8.1.post1 [required: >=0.8]
  │     │  ├─ python 3.13.15 [required: >=3.9]
  │     │  └─ pyyaml 6.0.3 [required: any]
  │     │     └─ dependencies of pyyaml displayed above
  │     ├─ google-crc32c 1.9.1 [required: >=1.5]
  │     │  ├─ python 3.13.15 [required: any]
  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  ├─ libgcc 16.2.0 [required: >=15]
  │     │  │  └─ dependencies of libgcc displayed above
  │     │  ├─ libcrc32c 1.1.2 [required: >=1.1,<2.0a0]
  │     │  │  └─ dependencies of libcrc32c displayed above
  │     │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │     └─ msgspec 0.22.0 [required: >=0.19]
  │        ├─ __glibc [required: >=2.17,<3.0.a0]
  │        ├─ libgcc 16.2.0 [required: >=15]
  │        │  └─ dependencies of libgcc displayed above
  │        ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │        └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ scikit-image 0.26.0 [required: any]
  │  ├─ imageio 2.37.4 [required: >=2.33,!=2.35.0]
  │  │  └─ dependencies of imageio displayed above
  │  ├─ lazy-loader 0.6 [required: >=0.4]
  │  │  ├─ packaging 26.3 [required: any]
  │  │  │  └─ dependencies of packaging displayed above
  │  │  └─ python 3.13.15 [required: >=3.11]
  │  ├─ networkx 3.7 [required: >=3.0]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ numpy 2.5.3 [required: >=1.23,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ packaging 26.3 [required: >=21.0]
  │  │  └─ dependencies of packaging displayed above
  │  ├─ pillow 12.3.0 [required: >=10.1]
  │  │  └─ dependencies of pillow displayed above
  │  ├─ python 3.13.15 [required: any]
  │  ├─ scipy 1.18.1 [required: >=1.11.4]
  │  │  └─ dependencies of scipy displayed above
  │  ├─ tifffile 2026.9.20 [required: >=2022.8.12]
  │  │  └─ dependencies of tifffile displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  └─ scipy 1.18.1 [required: any]
     └─ dependencies of scipy displayed above
choicemodels==0.3
  ├─ numpy 2.5.3 [required: >=1.21]
  │  └─ dependencies of numpy displayed above
  ├─ pandas 3.0.6 [required: >=1.5,<4]
  │  └─ dependencies of pandas displayed above
  ├─ patsy 1.0.3 [required: >=0.5]
  │  └─ dependencies of patsy displayed above
  ├─ python 3.13.15 [required: >=3.10]
  ├─ scipy 1.18.1 [required: >=1.7]
  │  └─ dependencies of scipy displayed above
  ├─ statsmodels 0.15.0 [required: >=0.13]
  │  └─ dependencies of statsmodels displayed above
  └─ tqdm 4.70.1 [required: >=4.64]
     └─ dependencies of tqdm displayed above
cssselect==1.6.0
  └─ python 3.13.15 [required: any]
hickle==5.0.4
  ├─ python 3.13.15 [required: any]
  ├─ numpy 2.5.3 [required: >=1.8,!=1.20]
  │  └─ dependencies of numpy displayed above
  ├─ h5py 3.16.0 [required: >=2.10.0]
  │  └─ dependencies of h5py displayed above
  └─ six 1.17.0 [required: any]
     └─ dependencies of six displayed above
jupyter-resource-usage==1.3.0
  ├─ jupyter_server 2.21.1 [required: >=2.0.0,<3]
  │  ├─ anyio 4.15.1 [required: >=3.1.0]
  │  │  └─ dependencies of anyio displayed above
  │  ├─ argon2-cffi 25.1.0 [required: >=21.1]
  │  │  ├─ argon2-cffi-bindings 26.1.0 [required: any]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ cffi 2.1.1 [required: >=1.0.1]
  │  │  │  │  └─ dependencies of cffi displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  ├─ python 3.13.15 [required: >=3.9]
  │  │  └─ typing-extensions 4.16.0 [required: any]
  │  │     └─ dependencies of typing-extensions displayed above
  │  ├─ jinja2 3.1.6 [required: >=3.0.3]
  │  │  └─ dependencies of jinja2 displayed above
  │  ├─ jupyter_client 8.10.0 [required: >=7.4.4]
  │  │  └─ dependencies of jupyter_client displayed above
  │  ├─ jupyter_core 5.9.1 [required: >=4.12,!=5.0.*]
  │  │  └─ dependencies of jupyter_core displayed above
  │  ├─ jupyter_events 0.12.1 [required: >=0.11.0]
  │  │  ├─ jsonschema-with-format-nongpl 4.26.0 [required: >=4.18.0]
  │  │  │  ├─ jsonschema 4.26.0 [required: >=4.26.0,<4.26.1.0a0]
  │  │  │  │  ├─ attrs 26.1.0 [required: >=22.2.0]
  │  │  │  │  │  └─ dependencies of attrs displayed above
  │  │  │  │  ├─ jsonschema-specifications 2025.9.1 [required: >=2023.3.6]
  │  │  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  │  │  └─ referencing 0.37.0 [required: >=0.31.0]
  │  │  │  │  │     ├─ attrs 26.1.0 [required: >=22.2.0]
  │  │  │  │  │     │  └─ dependencies of attrs displayed above
  │  │  │  │  │     ├─ python 3.13.15 [required: any]
  │  │  │  │  │     ├─ rpds-py 2026.6.3 [required: >=0.7.0]
  │  │  │  │  │     │  ├─ python 3.13.15 [required: any]
  │  │  │  │  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │     │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │     │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │     │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  │  │  │     └─ typing_extensions 4.16.0 [required: >=4.4.0]
  │  │  │  │  │        └─ dependencies of typing_extensions displayed above
  │  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  │  ├─ referencing 0.37.0 [required: >=0.28.4]
  │  │  │  │  │  └─ dependencies of referencing displayed above
  │  │  │  │  └─ rpds-py 2026.6.3 [required: >=0.25.0]
  │  │  │  │     └─ dependencies of rpds-py displayed above
  │  │  │  ├─ fqdn 1.5.1 [required: any]
  │  │  │  │  ├─ cached-property 2.0.1 [required: >=1.3.0]
  │  │  │  │  │  └─ dependencies of cached-property displayed above
  │  │  │  │  └─ python 3.13.15 [required: >=3.9,<4]
  │  │  │  ├─ idna 3.20 [required: any]
  │  │  │  │  └─ dependencies of idna displayed above
  │  │  │  ├─ isoduration 20.11.0 [required: any]
  │  │  │  │  ├─ arrow 1.4.0 [required: >=0.15.0]
  │  │  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  │  │  ├─ python-dateutil 2.9.0.post0 [required: >=2.7.0]
  │  │  │  │  │  │  └─ dependencies of python-dateutil displayed above
  │  │  │  │  │  └─ python-tzdata 2026.4 [required: any]
  │  │  │  │  │     └─ python 3.13.15 [required: any]
  │  │  │  │  └─ python 3.13.15 [required: >=3.9]
  │  │  │  ├─ jsonpointer 3.1.1 [required: >1.13]
  │  │  │  │  └─ python 3.13.15 [required: any]
  │  │  │  ├─ rfc3339-validator 0.1.4 [required: any]
  │  │  │  │  ├─ python 3.13.15 [required: >=3.9]
  │  │  │  │  └─ six 1.17.0 [required: any]
  │  │  │  │     └─ dependencies of six displayed above
  │  │  │  ├─ rfc3986-validator 0.1.1 [required: >0.1.0]
  │  │  │  │  └─ python 3.13.15 [required: any]
  │  │  │  ├─ rfc3987-syntax 1.1.0 [required: >=1.1.0]
  │  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  │  └─ lark 1.3.1 [required: >=1.2.2]
  │  │  │  │     └─ python 3.13.15 [required: >=3.10]
  │  │  │  ├─ uri-template 1.3.0 [required: any]
  │  │  │  │  └─ python 3.13.15 [required: >=3.9]
  │  │  │  └─ webcolors 25.10.0 [required: >=24.6.0]
  │  │  │     └─ python 3.13.15 [required: >=3.10]
  │  │  ├─ packaging 26.3 [required: any]
  │  │  │  └─ dependencies of packaging displayed above
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ python-json-logger 4.2.0 [required: >=2.0.4]
  │  │  │  ├─ python 3.13.15 [required: >=3.10]
  │  │  │  └─ typing_extensions 4.16.0 [required: any]
  │  │  │     └─ dependencies of typing_extensions displayed above
  │  │  ├─ pyyaml 6.0.3 [required: >=5.3]
  │  │  │  └─ dependencies of pyyaml displayed above
  │  │  ├─ referencing 0.37.0 [required: any]
  │  │  │  └─ dependencies of referencing displayed above
  │  │  ├─ rfc3339-validator 0.1.4 [required: any]
  │  │  │  └─ dependencies of rfc3339-validator displayed above
  │  │  ├─ rfc3986-validator 0.1.1 [required: >=0.1.1]
  │  │  │  └─ dependencies of rfc3986-validator displayed above
  │  │  └─ traitlets 5.16.1 [required: >=5.3]
  │  │     └─ dependencies of traitlets displayed above
  │  ├─ jupyter_server_terminals 0.5.4 [required: >=0.4.4]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ terminado 0.18.1 [required: >=0.8.3]
  │  │     ├─ __unix [required: any]
  │  │     ├─ ptyprocess 0.7.0 [required: any]
  │  │     │  └─ dependencies of ptyprocess displayed above
  │  │     ├─ python 3.13.15 [required: any]
  │  │     └─ tornado 6.5.10 [required: >=6.1.0]
  │  │        └─ dependencies of tornado displayed above
  │  ├─ nbconvert-core 7.17.1 [required: >=6.4.4]
  │  │  ├─ beautifulsoup4 4.15.0 [required: any]
  │  │  │  └─ dependencies of beautifulsoup4 displayed above
  │  │  ├─ bleach-with-css 6.4.0 [required: !=5.0.0]
  │  │  │  ├─ bleach 6.4.0 [required: ==6.4.0, pyhcf101f3_0]
  │  │  │  │  └─ dependencies of bleach displayed above
  │  │  │  └─ tinycss2 1.4.0 [required: any]
  │  │  │     ├─ python 3.13.15 [required: >=3.5]
  │  │  │     └─ webencodings 0.5.1 [required: >=0.4]
  │  │  │        └─ dependencies of webencodings displayed above
  │  │  ├─ defusedxml 0.7.1 [required: any]
  │  │  │  └─ python 3.13.15 [required: >=3.6]
  │  │  ├─ importlib-metadata 9.0.1 [required: >=3.6]
  │  │  │  └─ dependencies of importlib-metadata displayed above
  │  │  ├─ jinja2 3.1.6 [required: >=3.0]
  │  │  │  └─ dependencies of jinja2 displayed above
  │  │  ├─ jupyter_core 5.9.1 [required: >=4.7]
  │  │  │  └─ dependencies of jupyter_core displayed above
  │  │  ├─ jupyterlab_pygments 0.3.0 [required: any]
  │  │  │  ├─ pygments 2.21.0 [required: >=2.4.1,<3]
  │  │  │  │  └─ dependencies of pygments displayed above
  │  │  │  └─ python 3.13.15 [required: >=3.9]
  │  │  ├─ markupsafe 3.0.3 [required: >=2.0]
  │  │  │  └─ dependencies of markupsafe displayed above
  │  │  ├─ mistune 3.3.4 [required: >=2.0.3,<4]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  └─ typing_extensions 4.16.0 [required: any]
  │  │  │     └─ dependencies of typing_extensions displayed above
  │  │  ├─ nbclient 0.11.0 [required: >=0.5.0]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  ├─ jupyter_client 8.10.0 [required: >=7.0.0]
  │  │  │  │  └─ dependencies of jupyter_client displayed above
  │  │  │  ├─ jupyter_core 5.9.1 [required: >=5.4]
  │  │  │  │  └─ dependencies of jupyter_core displayed above
  │  │  │  ├─ nbformat 5.11.1 [required: >=5.2.0]
  │  │  │  │  ├─ jsonschema 4.26.0 [required: >=2.6]
  │  │  │  │  │  └─ dependencies of jsonschema displayed above
  │  │  │  │  ├─ jupyter_core 5.9.1 [required: >=4.12,!=5.0.*]
  │  │  │  │  │  └─ dependencies of jupyter_core displayed above
  │  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  │  ├─ python-fastjsonschema 2.22.2 [required: >=2.15]
  │  │  │  │  │  └─ python 3.13.15 [required: any]
  │  │  │  │  └─ traitlets 5.16.1 [required: >=5.1]
  │  │  │  │     └─ dependencies of traitlets displayed above
  │  │  │  └─ traitlets 5.16.1 [required: >=5.13]
  │  │  │     └─ dependencies of traitlets displayed above
  │  │  ├─ nbformat 5.11.1 [required: >=5.7]
  │  │  │  └─ dependencies of nbformat displayed above
  │  │  ├─ packaging 26.3 [required: any]
  │  │  │  └─ dependencies of packaging displayed above
  │  │  ├─ pandocfilters 1.5.0 [required: >=1.4.1]
  │  │  │  └─ python 3.13.15 [required: !=3.0,!=3.1,!=3.2,!=3.3]
  │  │  ├─ pygments 2.21.0 [required: >=2.4.1]
  │  │  │  └─ dependencies of pygments displayed above
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ traitlets 5.16.1 [required: >=5.1]
  │  │     └─ dependencies of traitlets displayed above
  │  ├─ nbformat 5.11.1 [required: >=5.3.0]
  │  │  └─ dependencies of nbformat displayed above
  │  ├─ overrides 7.7.0 [required: >=5.0]
  │  │  ├─ python 3.13.15 [required: >=3.9]
  │  │  └─ typing_utils 0.1.0 [required: any]
  │  │     └─ python 3.13.15 [required: >=3.9]
  │  ├─ packaging 26.3 [required: >=22.0]
  │  │  └─ dependencies of packaging displayed above
  │  ├─ prometheus_client 0.26.0 [required: >=0.9]
  │  │  └─ python 3.13.15 [required: >=3.10]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ pyzmq 27.2.0 [required: >=24]
  │  │  └─ dependencies of pyzmq displayed above
  │  ├─ send2trash 2.1.0 [required: >=1.8.2]
  │  │  ├─ __linux [required: any]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ terminado 0.18.1 [required: >=0.8.3]
  │  │  └─ dependencies of terminado displayed above
  │  ├─ tornado 6.5.10 [required: >=6.2.0]
  │  │  └─ dependencies of tornado displayed above
  │  ├─ traitlets 5.16.1 [required: >=5.6.0]
  │  │  └─ dependencies of traitlets displayed above
  │  └─ websocket-client 1.9.2 [required: >=1.7]
  │     └─ python 3.13.15 [required: any]
  ├─ psutil 7.2.2 [required: >=5.6.0]
  │  └─ dependencies of psutil displayed above
  ├─ python 3.13.15 [required: >=3.10]
  └─ pyzmq 27.2.0 [required: >=19]
     └─ dependencies of pyzmq displayed above
pylogit==1.0.1
  ├─ future 1.0.0 [required: >=0.16]
  │  └─ dependencies of future displayed above
  ├─ numpy 2.5.3 [required: >=1.10.2]
  │  └─ dependencies of numpy displayed above
  ├─ pandas 3.0.6 [required: >=0.16.2]
  │  └─ dependencies of pandas displayed above
  ├─ python 3.13.15 [required: >=3.9]
  ├─ scipy 1.18.1 [required: >=0.16.1]
  │  └─ dependencies of scipy displayed above
  ├─ statsmodels 0.15.0 [required: >=0.6.1]
  │  └─ dependencies of statsmodels displayed above
  └─ tqdm 4.70.1 [required: >=4.15.0]
     └─ dependencies of tqdm displayed above
unidecode==1.4.0
  └─ python 3.13.15 [required: any]
flake8==7.5.0
  ├─ mccabe 0.7.0 [required: >=0.7.0,<0.8.0]
  │  └─ python 3.13.15 [required: >=3.9]
  ├─ pycodestyle 2.15.0 [required: >=2.15.0,<2.16.0]
  │  └─ python 3.13.15 [required: any]
  ├─ pyflakes 4.1.0 [required: >=4.1.0,<4.2.0]
  │  └─ python 3.13.15 [required: >=3.11]
  └─ python 3.13.15 [required: >=3.11]
selenium==4.51.0
  ├─ certifi 2026.7.22 [required: >=2026.2.25]
  │  └─ dependencies of certifi displayed above
  ├─ python 3.13.15 [required: any]
  ├─ selenium-manager 4.51.0 [required: 4.51.*]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  └─ libgcc 16.2.0 [required: >=15]
  │     └─ dependencies of libgcc displayed above
  ├─ trio 0.35.0 [required: >=0.31.0,<1.0]
  │  ├─ __unix [required: any]
  │  ├─ attrs 26.1.0 [required: >=23.2.0]
  │  │  └─ dependencies of attrs displayed above
  │  ├─ idna 3.20 [required: any]
  │  │  └─ dependencies of idna displayed above
  │  ├─ outcome 1.3.0.post0 [required: any]
  │  │  ├─ attrs 26.1.0 [required: >=19.2.0]
  │  │  │  └─ dependencies of attrs displayed above
  │  │  └─ python 3.13.15 [required: >=3.9]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ sniffio 1.3.1 [required: >=1.3.0]
  │  │  └─ dependencies of sniffio displayed above
  │  └─ sortedcontainers 2.4.0 [required: any]
  │     └─ dependencies of sortedcontainers displayed above
  ├─ trio-websocket 0.12.2 [required: >=0.12.2,<1.0]
  │  ├─ exceptiongroup 1.3.2 [required: any]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ typing_extensions 4.16.0 [required: >=4.6.0]
  │  │     └─ dependencies of typing_extensions displayed above
  │  ├─ outcome 1.3.0.post0 [required: >=1.2.0]
  │  │  └─ dependencies of outcome displayed above
  │  ├─ python 3.13.15 [required: any]
  │  ├─ trio 0.35.0 [required: >=0.11]
  │  │  └─ dependencies of trio displayed above
  │  └─ wsproto 1.3.2 [required: >=0.14]
  │     ├─ h11 0.16.0 [required: >=0.16.0,<1.0]
  │     │  └─ dependencies of h11 displayed above
  │     └─ python 3.13.15 [required: >=3.10]
  ├─ typing_extensions 4.16.0 [required: >=4.15.0,<5.0]
  │  └─ dependencies of typing_extensions displayed above
  ├─ urllib3 2.8.0 [required: >=2.6.3,<3.0]
  │  └─ dependencies of urllib3 displayed above
  └─ websocket-client 1.9.2 [required: >=1.8.0,<2.0]
     └─ dependencies of websocket-client displayed above
astroalign==2.6.2
  ├─ numpy 2.5.3 [required: >=1.17]
  │  └─ dependencies of numpy displayed above
  ├─ python 3.13.15 [required: >=3.10]
  ├─ scikit-image 0.26.0 [required: any]
  │  └─ dependencies of scikit-image displayed above
  ├─ scipy 1.18.1 [required: >=0.15]
  │  └─ dependencies of scipy displayed above
  └─ sep 1.4.1 [required: any]
     ├─ python 3.13.15 [required: any]
     ├─ libgcc 16.2.0 [required: >=15]
     │  └─ dependencies of libgcc displayed above
     ├─ __glibc [required: >=2.17,<3.0.a0]
     ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
     └─ numpy 2.5.3 [required: >=1.25,<3]
        └─ dependencies of numpy displayed above
octave_kernel==1.1.1
  ├─ ipykernel 7.3.0 [required: >=6.22.0]
  │  └─ dependencies of ipykernel displayed above
  ├─ jupyter_client 8.10.0 [required: >=8.1.0]
  │  └─ dependencies of jupyter_client displayed above
  ├─ metakernel 1.0.7 [required: >=1.0.6]
  │  ├─ ipykernel 7.3.0 [required: >5.5.6]
  │  │  └─ dependencies of ipykernel displayed above
  │  ├─ ipyparallel 9.2.0 [required: any]
  │  │  ├─ decorator 5.3.2 [required: any]
  │  │  │  └─ python 3.13.15 [required: >=3.11]
  │  │  ├─ ipykernel 7.3.0 [required: >=6.9.1]
  │  │  │  └─ dependencies of ipykernel displayed above
  │  │  ├─ ipython 9.17.1 [required: >=5]
  │  │  │  └─ dependencies of ipython displayed above
  │  │  ├─ jupyter_client 8.10.0 [required: >=7]
  │  │  │  └─ dependencies of jupyter_client displayed above
  │  │  ├─ psutil 7.2.2 [required: any]
  │  │  │  └─ dependencies of psutil displayed above
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ python-dateutil 2.9.0.post0 [required: >=2.1]
  │  │  │  └─ dependencies of python-dateutil displayed above
  │  │  ├─ pyzmq 27.2.0 [required: >=25]
  │  │  │  └─ dependencies of pyzmq displayed above
  │  │  ├─ tornado 6.5.10 [required: >=6.1]
  │  │  │  └─ dependencies of tornado displayed above
  │  │  ├─ tqdm 4.70.1 [required: any]
  │  │  │  └─ dependencies of tqdm displayed above
  │  │  └─ traitlets 5.16.1 [required: >=5]
  │  │     └─ dependencies of traitlets displayed above
  │  ├─ jedi 0.20.0 [required: >=0.18]
  │  │  └─ dependencies of jedi displayed above
  │  ├─ jupyter_core 5.9.1 [required: >=4.9.2]
  │  │  └─ dependencies of jupyter_core displayed above
  │  ├─ pexpect 4.9.0 [required: >=4.8]
  │  │  └─ dependencies of pexpect displayed above
  │  ├─ portalocker 4.4.2 [required: any]
  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  └─ python 3.13.15 [required: >=3.11]
  ├─ python 3.13.15 [required: >=3.11]
  └─ rpds-py 2026.6.3 [required: >=2026.5.1]
     └─ dependencies of rpds-py displayed above
textblob==0.20.1
  ├─ nltk 3.10.4 [required: >=3.1]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ click 8.5.0 [required: any]
  │  │  └─ dependencies of click displayed above
  │  ├─ joblib 1.6.0 [required: any]
  │  │  └─ dependencies of joblib displayed above
  │  ├─ regex 2026.12.10 [required: >=2021.8.3]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ tqdm 4.70.1 [required: any]
  │  │  └─ dependencies of tqdm displayed above
  │  └─ defusedxml 0.7.1 [required: any]
  │     └─ dependencies of defusedxml displayed above
  └─ python 3.13.15 [required: >=3.10]
fuzzywuzzy==0.18.0
  ├─ python 3.13.15 [required: >=3.9]
  └─ python-levenshtein 0.27.4 [required: >=0.12]
     ├─ levenshtein 0.27.4 [required: 0.27.4]
     │  ├─ __glibc [required: >=2.17,<3.0.a0]
     │  ├─ libgcc 16.2.0 [required: >=15]
     │  │  └─ dependencies of libgcc displayed above
     │  ├─ libstdcxx 16.2.0 [required: >=15]
     │  │  └─ dependencies of libstdcxx displayed above
     │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
     │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
     │  └─ rapidfuzz 3.14.7 [required: >=3.8.0,<4.0.0]
     │     ├─ python 3.13.15 [required: any]
     │     ├─ numpy 2.5.3 [required: any]
     │     │  └─ dependencies of numpy displayed above
     │     ├─ libstdcxx 16.2.0 [required: >=15]
     │     │  └─ dependencies of libstdcxx displayed above
     │     ├─ libgcc 16.2.0 [required: >=15]
     │     │  └─ dependencies of libgcc displayed above
     │     ├─ __glibc [required: >=2.17,<3.0.a0]
     │     └─ python_abi 3.13 [required: 3.13.*, *_cp313]
     └─ python 3.13.15 [required: >=3.10]
protobuf==6.33.5
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ libabseil 20260107.1 [required: >=20260107.1,<20260108.0a0]
  │  └─ dependencies of libabseil displayed above
  ├─ libgcc 16.2.0 [required: >=14]
  │  └─ dependencies of libgcc displayed above
  ├─ libstdcxx 16.2.0 [required: >=14]
  │  └─ dependencies of libstdcxx displayed above
  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  └─ dependencies of libzlib displayed above
  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
libpsl==0.23.1
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ libgcc 16.2.0 [required: >=15]
  │  └─ dependencies of libgcc displayed above
  ├─ libstdcxx 16.2.0 [required: >=15]
  │  └─ dependencies of libstdcxx displayed above
  └─ icu 75.1 [required: >=75.1,<76.0a0]
     └─ dependencies of icu displayed above
lxml==6.1.2
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ libgcc 16.2.0 [required: >=15]
  │  └─ dependencies of libgcc displayed above
  ├─ libxml2 2.15.1 [required: any]
  │  └─ dependencies of libxml2 displayed above
  ├─ libxml2-16 2.15.1 [required: >=2.14.6]
  │  └─ dependencies of libxml2-16 displayed above
  ├─ libxslt 1.1.43 [required: >=1.1.43,<2.0a0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libxml2 2.15.1 [required: any]
  │  │  └─ dependencies of libxml2 displayed above
  │  └─ libxml2-16 2.15.1 [required: >=2.14.6]
  │     └─ dependencies of libxml2-16 displayed above
  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  └─ dependencies of libzlib displayed above
  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
mamba==2.5.0
  ├─ libmamba 2.5.0 [required: >=2.5.0,<2.6.0a0]
  │  ├─ cpp-expected 1.3.1 [required: >=1.3.1,<1.3.2.0a0]
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  └─ dependencies of zstd displayed above
  │  ├─ reproc 14.2.8.post0 [required: >=14.2,<15.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │     └─ dependencies of libgcc displayed above
  │  ├─ spdlog 1.17.0 [required: >=1.17.0,<1.18.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ fmt 12.1.0 [required: >=12.1.0,<12.2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │     └─ dependencies of libstdcxx displayed above
  │  ├─ libarchive 3.8.9 [required: >=3.8.5,<3.9.0a0]
  │  │  └─ dependencies of libarchive displayed above
  │  ├─ openssl 3.6.4 [required: >=3.5.4,<4.0a0]
  │  │  └─ dependencies of openssl displayed above
  │  ├─ nlohmann_json-abi 3.12.0 [required: 3.12.0]
  │  ├─ fmt 12.1.0 [required: >=12.1.0,<12.2.0a0]
  │  │  └─ dependencies of fmt displayed above
  │  ├─ simdjson 4.2.4 [required: >=4.2.4,<4.3.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │     └─ dependencies of libstdcxx displayed above
  │  ├─ libsolv 0.7.40 [required: >=0.7.35,<0.8.0a0]
  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │     └─ dependencies of libzlib displayed above
  │  ├─ reproc-cpp 14.2.8.post0 [required: >=14.2,<15.0a0]
  │  │  ├─ reproc 14.2.8.post0 [required: >=14.2.8.post0,<14.3.0a0]
  │  │  │  └─ dependencies of reproc displayed above
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │     └─ dependencies of libgcc displayed above
  │  ├─ libcurl 8.18.0 [required: >=8.18.0,<9.0a0]
  │  │  └─ dependencies of libcurl displayed above
  │  └─ yaml-cpp 0.8.0 [required: >=0.8.0,<0.9.0a0]
  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     ├─ libgcc 16.2.0 [required: >=14]
  │     │  └─ dependencies of libgcc displayed above
  │     └─ libstdcxx 16.2.0 [required: >=14]
  │        └─ dependencies of libstdcxx displayed above
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ reproc-cpp 14.2.8.post0 [required: >=14.2,<15.0a0]
  │  └─ dependencies of reproc-cpp displayed above
  ├─ reproc 14.2.8.post0 [required: >=14.2,<15.0a0]
  │  └─ dependencies of reproc displayed above
  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
     └─ dependencies of zstd displayed above
octave==10.3.0
  ├─ ghostscript 10.08.0 [required: any]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  └─ libstdcxx 16.2.0 [required: >=15]
  │     └─ dependencies of libstdcxx displayed above
  ├─ texinfo 7.3 [required: any]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ ncurses 6.6 [required: >=6.6,<7.0a0]
  │  │  └─ dependencies of ncurses displayed above
  │  └─ perl 5.32.1 [required: >=5.32.1,<5.33.0a0, *_perl5]
  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     ├─ libgcc 16.2.0 [required: >=15]
  │     │  └─ dependencies of libgcc displayed above
  │     └─ libxcrypt 4.4.38 [required: >=4.4.38]
  │        ├─ libgcc 16.2.0 [required: >=14]
  │        │  └─ dependencies of libgcc displayed above
  │        └─ __glibc [required: >=2.17,<3.0.a0]
  ├─ gl2ps 1.4.2 [required: >=1.4.2,<1.4.3.0a0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libgl 1.7.0 [required: >=1.7.0,<2.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libglvnd 1.7.0 [required: 1.7.0, ha4b6fd6_5]
  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  └─ libglx 1.7.0 [required: 1.7.0, ha4b6fd6_5]
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     ├─ libglvnd 1.7.0 [required: 1.7.0, ha4b6fd6_5]
  │  │     │  └─ dependencies of libglvnd displayed above
  │  │     └─ xorg-libx11 1.8.13 [required: >=1.8.13,<2.0a0]
  │  │        ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │        ├─ libgcc 16.2.0 [required: >=14]
  │  │        │  └─ dependencies of libgcc displayed above
  │  │        └─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │           └─ dependencies of libxcb displayed above
  │  ├─ libpng 1.6.58 [required: >=1.6.55,<1.7.0a0]
  │  │  └─ dependencies of libpng displayed above
  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  └─ dependencies of libzlib displayed above
  │  └─ xorg-libxfixes 6.0.2 [required: >=6.0.2,<7.0a0]
  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     ├─ libgcc 16.2.0 [required: >=15]
  │     │  └─ dependencies of libgcc displayed above
  │     └─ xorg-libx11 1.8.13 [required: >=1.8.13,<2.0a0]
  │        └─ dependencies of xorg-libx11 displayed above
  ├─ fltk 1.3.10 [required: >=1.3.10,<1.4.0a0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ freetype 2.14.3 [required: >=2.12.1,<3.0a0]
  │  │  └─ dependencies of freetype displayed above
  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libglu 9.0.3 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libopengl 1.7.0 [required: >=1.7.0,<2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libglvnd 1.7.0 [required: 1.7.0, ha4b6fd6_5]
  │  │  │     └─ dependencies of libglvnd displayed above
  │  │  └─ libstdcxx 16.2.0 [required: >=13]
  │  │     └─ dependencies of libstdcxx displayed above
  │  ├─ libjpeg-turbo 3.2.0 [required: >=3.0.0,<4.0a0]
  │  │  └─ dependencies of libjpeg-turbo displayed above
  │  ├─ libpng 1.6.58 [required: >=1.6.44,<1.7.0a0]
  │  │  └─ dependencies of libpng displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=13]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │  └─ dependencies of libxcb displayed above
  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  └─ dependencies of libzlib displayed above
  │  ├─ xorg-libice 1.1.2 [required: >=1.1.1,<2.0a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ xorg-libsm 1.2.6 [required: >=1.2.4,<2.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ xorg-libice 1.1.2 [required: >=1.1.2,<2.0a0]
  │  │  │  └─ dependencies of xorg-libice displayed above
  │  │  └─ libuuid 2.42.4 [required: >=2.42.2,<3.0a0]
  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │     │  └─ dependencies of libgcc displayed above
  │  │     └─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ xorg-libx11 1.8.13 [required: >=1.8.10,<2.0a0]
  │  │  └─ dependencies of xorg-libx11 displayed above
  │  ├─ xorg-libxau 1.0.12 [required: >=1.0.11,<2.0a0]
  │  │  └─ dependencies of xorg-libxau displayed above
  │  ├─ xorg-libxdmcp 1.1.5 [required: >=1.1.5,<2.0a0]
  │  │  └─ dependencies of xorg-libxdmcp displayed above
  │  ├─ xorg-libxext 1.3.7 [required: >=1.3.6,<2.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ xorg-libx11 1.8.13 [required: >=1.8.13,<2.0a0]
  │  │     └─ dependencies of xorg-libx11 displayed above
  │  ├─ xorg-libxfixes 6.0.2 [required: >=6.0.1,<7.0a0]
  │  │  └─ dependencies of xorg-libxfixes displayed above
  │  └─ xorg-libxrender 0.9.12 [required: >=0.9.11,<0.10.0a0]
  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     ├─ libgcc 16.2.0 [required: >=14]
  │     │  └─ dependencies of libgcc displayed above
  │     └─ xorg-libx11 1.8.13 [required: >=1.8.13,<2.0a0]
  │        └─ dependencies of xorg-libx11 displayed above
  ├─ pcre 8.45 [required: >=8.45,<9.0a0]
  │  ├─ libgcc-ng 16.2.0 [required: >=9.3.0]
  │  │  └─ dependencies of libgcc-ng displayed above
  │  └─ libstdcxx-ng 16.2.0 [required: >=9.3.0]
  │     └─ dependencies of libstdcxx-ng displayed above
  ├─ readline 8.3 [required: >=8.3,<9.0a0]
  │  └─ dependencies of readline displayed above
  ├─ arpack 3.9.1 [required: >=3.9.1,<3.10.0a0, nompi_*]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  └─ dependencies of libblas displayed above
  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libgfortran 16.2.0 [required: any]
  │  │  └─ dependencies of libgfortran displayed above
  │  ├─ libgfortran5 16.2.0 [required: >=13.3.0]
  │  │  └─ dependencies of libgfortran5 displayed above
  │  ├─ liblapack 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  └─ dependencies of liblapack displayed above
  │  └─ libstdcxx 16.2.0 [required: >=13]
  │     └─ dependencies of libstdcxx displayed above
  ├─ curl 8.18.0 [required: any]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ krb5 1.21.3 [required: >=1.21.3,<1.22.0a0]
  │  │  └─ dependencies of krb5 displayed above
  │  ├─ libcurl 8.18.0 [required: 8.18.0, h4e3cde8_0]
  │  │  └─ dependencies of libcurl displayed above
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libssh2 1.11.1 [required: >=1.11.1,<2.0a0]
  │  │  └─ dependencies of libssh2 displayed above
  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  └─ dependencies of libzlib displayed above
  │  ├─ openssl 3.6.4 [required: >=3.5.4,<4.0a0]
  │  │  └─ dependencies of openssl displayed above
  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │     └─ dependencies of zstd displayed above
  ├─ sundials 7.6.0 [required: >=7.6.0,<7.7.0a0]
  │  ├─ suitesparse 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │  ├─ libsuitesparseconfig 7.10.1 [required: ==7.10.1, h92d6892_7100102]
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgfortran5 16.2.0 [required: >=13.3.0]
  │  │  │  │  └─ dependencies of libgfortran5 displayed above
  │  │  │  ├─ libgfortran 16.2.0 [required: any]
  │  │  │  │  └─ dependencies of libgfortran displayed above
  │  │  │  ├─ _x86_64-microarch-level 3 [required: >=3]
  │  │  │  │  └─ __archspec [required: 1.*, x86_64_v3]
  │  │  │  └─ _openmp_mutex 4.5 [required: >=4.5]
  │  │  │     └─ dependencies of _openmp_mutex displayed above
  │  │  ├─ libamd 3.3.3 [required: ==3.3.3, haaf9dc3_7100102]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ _x86_64-microarch-level 3 [required: >=3]
  │  │  │  │  └─ dependencies of _x86_64-microarch-level displayed above
  │  │  │  ├─ libgfortran5 16.2.0 [required: >=13.3.0]
  │  │  │  │  └─ dependencies of libgfortran5 displayed above
  │  │  │  ├─ libgfortran 16.2.0 [required: any]
  │  │  │  │  └─ dependencies of libgfortran displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │  │     └─ dependencies of libsuitesparseconfig displayed above
  │  │  ├─ libbtf 2.3.2 [required: ==2.3.2, h32481e8_7100102]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ _x86_64-microarch-level 3 [required: >=3]
  │  │  │  │  └─ dependencies of _x86_64-microarch-level displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │  │     └─ dependencies of libsuitesparseconfig displayed above
  │  │  ├─ libcamd 3.3.3 [required: ==3.3.3, h32481e8_7100102]
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ _x86_64-microarch-level 3 [required: >=3]
  │  │  │  │  └─ dependencies of _x86_64-microarch-level displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │  │     └─ dependencies of libsuitesparseconfig displayed above
  │  │  ├─ libccolamd 3.3.4 [required: ==3.3.4, h32481e8_7100102]
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ _x86_64-microarch-level 3 [required: >=3]
  │  │  │  │  └─ dependencies of _x86_64-microarch-level displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │  │     └─ dependencies of libsuitesparseconfig displayed above
  │  │  ├─ libcolamd 3.3.4 [required: ==3.3.4, h32481e8_7100102]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ _x86_64-microarch-level 3 [required: >=3]
  │  │  │  │  └─ dependencies of _x86_64-microarch-level displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │  │     └─ dependencies of libsuitesparseconfig displayed above
  │  │  ├─ libcholmod 5.3.1 [required: ==5.3.1, h59ddab4_7100102]
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ _x86_64-microarch-level 3 [required: >=3]
  │  │  │  │  └─ dependencies of _x86_64-microarch-level displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ _openmp_mutex 4.5 [required: >=4.5]
  │  │  │  │  └─ dependencies of _openmp_mutex displayed above
  │  │  │  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  │  └─ dependencies of libblas displayed above
  │  │  │  ├─ libcolamd 3.3.4 [required: >=3.3.4,<4.0a0]
  │  │  │  │  └─ dependencies of libcolamd displayed above
  │  │  │  ├─ libccolamd 3.3.4 [required: >=3.3.4,<4.0a0]
  │  │  │  │  └─ dependencies of libccolamd displayed above
  │  │  │  ├─ libamd 3.3.3 [required: >=3.3.3,<4.0a0]
  │  │  │  │  └─ dependencies of libamd displayed above
  │  │  │  ├─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │  │  │  └─ dependencies of libsuitesparseconfig displayed above
  │  │  │  ├─ libcamd 3.3.3 [required: >=3.3.3,<4.0a0]
  │  │  │  │  └─ dependencies of libcamd displayed above
  │  │  │  └─ liblapack 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │     └─ dependencies of liblapack displayed above
  │  │  ├─ libcxsparse 4.4.1 [required: ==4.4.1, h32481e8_7100102]
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ _x86_64-microarch-level 3 [required: >=3]
  │  │  │  │  └─ dependencies of _x86_64-microarch-level displayed above
  │  │  │  ├─ _openmp_mutex 4.5 [required: >=4.5]
  │  │  │  │  └─ dependencies of _openmp_mutex displayed above
  │  │  │  └─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │  │     └─ dependencies of libsuitesparseconfig displayed above
  │  │  ├─ libldl 3.3.2 [required: ==3.3.2, h32481e8_7100102]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ _x86_64-microarch-level 3 [required: >=3]
  │  │  │  │  └─ dependencies of _x86_64-microarch-level displayed above
  │  │  │  └─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │  │     └─ dependencies of libsuitesparseconfig displayed above
  │  │  ├─ libklu 2.3.5 [required: ==2.3.5, hf24d653_7100102]
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ _x86_64-microarch-level 3 [required: >=3]
  │  │  │  │  └─ dependencies of _x86_64-microarch-level displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ _openmp_mutex 4.5 [required: >=4.5]
  │  │  │  │  └─ dependencies of _openmp_mutex displayed above
  │  │  │  ├─ libamd 3.3.3 [required: >=3.3.3,<4.0a0]
  │  │  │  │  └─ dependencies of libamd displayed above
  │  │  │  ├─ libbtf 2.3.2 [required: >=2.3.2,<3.0a0]
  │  │  │  │  └─ dependencies of libbtf displayed above
  │  │  │  ├─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │  │  │  └─ dependencies of libsuitesparseconfig displayed above
  │  │  │  ├─ libcholmod 5.3.1 [required: >=5.3.1,<6.0a0]
  │  │  │  │  └─ dependencies of libcholmod displayed above
  │  │  │  ├─ libcblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  │  └─ dependencies of libcblas displayed above
  │  │  │  ├─ liblapack 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  │  └─ dependencies of liblapack displayed above
  │  │  │  ├─ metis 5.1.0 [required: >=5.1.0,<5.1.1.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libcolamd 3.3.4 [required: >=3.3.4,<4.0a0]
  │  │  │  │  └─ dependencies of libcolamd displayed above
  │  │  │  ├─ libccolamd 3.3.4 [required: >=3.3.4,<4.0a0]
  │  │  │  │  └─ dependencies of libccolamd displayed above
  │  │  │  ├─ libcamd 3.3.3 [required: >=3.3.3,<4.0a0]
  │  │  │  │  └─ dependencies of libcamd displayed above
  │  │  │  └─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │     └─ dependencies of libblas displayed above
  │  │  ├─ libumfpack 6.3.5 [required: ==6.3.5, heb53515_7100102]
  │  │  │  ├─ _x86_64-microarch-level 3 [required: >=3]
  │  │  │  │  └─ dependencies of _x86_64-microarch-level displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │  │  │  └─ dependencies of libsuitesparseconfig displayed above
  │  │  │  ├─ libcholmod 5.3.1 [required: >=5.3.1,<6.0a0]
  │  │  │  │  └─ dependencies of libcholmod displayed above
  │  │  │  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  │  └─ dependencies of libblas displayed above
  │  │  │  └─ libamd 3.3.3 [required: >=3.3.3,<4.0a0]
  │  │  │     └─ dependencies of libamd displayed above
  │  │  ├─ libparu 1.0.0 [required: ==1.0.0, h17147ab_7100102]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ _x86_64-microarch-level 3 [required: >=3]
  │  │  │  │  └─ dependencies of _x86_64-microarch-level displayed above
  │  │  │  ├─ _openmp_mutex 4.5 [required: >=4.5]
  │  │  │  │  └─ dependencies of _openmp_mutex displayed above
  │  │  │  ├─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │  │  │  └─ dependencies of libsuitesparseconfig displayed above
  │  │  │  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  │  └─ dependencies of libblas displayed above
  │  │  │  └─ libumfpack 6.3.5 [required: >=6.3.5,<7.0a0]
  │  │  │     └─ dependencies of libumfpack displayed above
  │  │  ├─ librbio 4.3.4 [required: ==4.3.4, h32481e8_7100102]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ _x86_64-microarch-level 3 [required: >=3]
  │  │  │  │  └─ dependencies of _x86_64-microarch-level displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │  │     └─ dependencies of libsuitesparseconfig displayed above
  │  │  ├─ libspex 3.2.3 [required: ==3.2.3, had10066_7100102]
  │  │  │  ├─ _x86_64-microarch-level 3 [required: >=3]
  │  │  │  │  └─ dependencies of _x86_64-microarch-level displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ _openmp_mutex 4.5 [required: >=4.5]
  │  │  │  │  └─ dependencies of _openmp_mutex displayed above
  │  │  │  ├─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │  │  │  └─ dependencies of libsuitesparseconfig displayed above
  │  │  │  ├─ libamd 3.3.3 [required: >=3.3.3,<4.0a0]
  │  │  │  │  └─ dependencies of libamd displayed above
  │  │  │  ├─ mpfr 4.2.2 [required: >=4.2.1,<5.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ gmp 6.3.0 [required: >=6.3.0,<7.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  ├─ gmp 6.3.0 [required: >=6.3.0,<7.0a0]
  │  │  │  │  └─ dependencies of gmp displayed above
  │  │  │  └─ libcolamd 3.3.4 [required: >=3.3.4,<4.0a0]
  │  │  │     └─ dependencies of libcolamd displayed above
  │  │  └─ libspqr 4.3.4 [required: ==4.3.4, h852d39f_7100102]
  │  │     ├─ libgcc 16.2.0 [required: >=13]
  │  │     │  └─ dependencies of libgcc displayed above
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     ├─ libstdcxx 16.2.0 [required: >=13]
  │  │     │  └─ dependencies of libstdcxx displayed above
  │  │     ├─ _x86_64-microarch-level 3 [required: >=3]
  │  │     │  └─ dependencies of _x86_64-microarch-level displayed above
  │  │     ├─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │     │  └─ dependencies of libsuitesparseconfig displayed above
  │  │     ├─ libcholmod 5.3.1 [required: >=5.3.1,<6.0a0]
  │  │     │  └─ dependencies of libcholmod displayed above
  │  │     ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │     │  └─ dependencies of libblas displayed above
  │  │     └─ liblapack 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │        └─ dependencies of liblapack displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgfortran5 16.2.0 [required: >=14.3.0]
  │  │  └─ dependencies of libgfortran5 displayed above
  │  ├─ libgfortran 16.2.0 [required: any]
  │  │  └─ dependencies of libgfortran displayed above
  │  ├─ liblapack 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  └─ dependencies of liblapack displayed above
  │  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  └─ dependencies of libblas displayed above
  │  ├─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  │  └─ dependencies of libsuitesparseconfig displayed above
  │  ├─ libamd 3.3.3 [required: >=3.3.3,<4.0a0]
  │  │  └─ dependencies of libamd displayed above
  │  ├─ libbtf 2.3.2 [required: >=2.3.2,<3.0a0]
  │  │  └─ dependencies of libbtf displayed above
  │  ├─ libcamd 3.3.3 [required: >=3.3.3,<4.0a0]
  │  │  └─ dependencies of libcamd displayed above
  │  ├─ libccolamd 3.3.4 [required: >=3.3.4,<4.0a0]
  │  │  └─ dependencies of libccolamd displayed above
  │  ├─ libcolamd 3.3.4 [required: >=3.3.4,<4.0a0]
  │  │  └─ dependencies of libcolamd displayed above
  │  ├─ libcholmod 5.3.1 [required: >=5.3.1,<6.0a0]
  │  │  └─ dependencies of libcholmod displayed above
  │  ├─ libcxsparse 4.4.1 [required: >=4.4.1,<5.0a0]
  │  │  └─ dependencies of libcxsparse displayed above
  │  ├─ libldl 3.3.2 [required: >=3.3.2,<4.0a0]
  │  │  └─ dependencies of libldl displayed above
  │  ├─ libklu 2.3.5 [required: >=2.3.5,<3.0a0]
  │  │  └─ dependencies of libklu displayed above
  │  ├─ libumfpack 6.3.5 [required: >=6.3.5,<7.0a0]
  │  │  └─ dependencies of libumfpack displayed above
  │  ├─ libparu 1.0.0 [required: >=1.0.0,<2.0a0]
  │  │  └─ dependencies of libparu displayed above
  │  ├─ librbio 4.3.4 [required: >=4.3.4,<5.0a0]
  │  │  └─ dependencies of librbio displayed above
  │  ├─ libspex 3.2.3 [required: >=3.2.3,<4.0a0]
  │  │  └─ dependencies of libspex displayed above
  │  └─ libspqr 4.3.4 [required: >=4.3.4,<5.0a0]
  │     └─ dependencies of libspqr displayed above
  ├─ fftw 3.3.11 [required: >=3.3.10,<4.0a0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libgfortran 16.2.0 [required: any]
  │  │  └─ dependencies of libgfortran displayed above
  │  ├─ libgfortran5 16.2.0 [required: >=15.3.0]
  │  │  └─ dependencies of libgfortran5 displayed above
  │  └─ libstdcxx 16.2.0 [required: >=15]
  │     └─ dependencies of libstdcxx displayed above
  ├─ fontconfig 2.18.3 [required: >=2.17.1,<3.0a0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libexpat 2.8.5 [required: >=2.8.1,<3.0a0]
  │  │  └─ dependencies of libexpat displayed above
  │  ├─ libfreetype 2.14.3 [required: >=2.14.3]
  │  │  └─ dependencies of libfreetype displayed above
  │  ├─ libfreetype6 2.14.3 [required: >=2.14.3]
  │  │  └─ dependencies of libfreetype6 displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libuuid 2.42.4 [required: >=2.42.2,<3.0a0]
  │  │  └─ dependencies of libuuid displayed above
  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │     └─ dependencies of libzlib displayed above
  ├─ freetype 2.14.3 [required: any]
  │  └─ dependencies of freetype displayed above
  ├─ glpk 5.0 [required: >=5.0,<6.0a0]
  │  ├─ gmp 6.3.0 [required: >=6.2.1,<7.0a0]
  │  │  └─ dependencies of gmp displayed above
  │  └─ libgcc-ng 16.2.0 [required: >=9.3.0]
  │     └─ dependencies of libgcc-ng displayed above
  ├─ gnuplot 6.0.4 [required: any]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ cairo 1.18.4 [required: >=1.18.4,<2.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ fontconfig 2.18.3 [required: >=2.15.0,<3.0a0]
  │  │  │  └─ dependencies of fontconfig displayed above
  │  │  ├─ fonts-conda-ecosystem 1 [required: any]
  │  │  │  └─ fonts-conda-forge 1 [required: any]
  │  │  │     ├─ font-ttf-ubuntu 0.83 [required: any]
  │  │  │     ├─ font-ttf-inconsolata 3.000 [required: any]
  │  │  │     ├─ font-ttf-dejavu-sans-mono 2.37 [required: any]
  │  │  │     └─ font-ttf-source-code-pro 2.038 [required: any]
  │  │  ├─ freetype 2.14.3 [required: >=2.12.1,<3.0a0]
  │  │  │  └─ dependencies of freetype displayed above
  │  │  ├─ icu 75.1 [required: >=75.1,<76.0a0]
  │  │  │  └─ dependencies of icu displayed above
  │  │  ├─ libexpat 2.8.5 [required: >=2.6.4,<3.0a0]
  │  │  │  └─ dependencies of libexpat displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libglib 2.90.0 [required: >=2.82.2,<3.0a0]
  │  │  │  └─ dependencies of libglib displayed above
  │  │  ├─ libpng 1.6.58 [required: >=1.6.47,<1.7.0a0]
  │  │  │  └─ dependencies of libpng displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=13]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │  │  └─ dependencies of libxcb displayed above
  │  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  └─ dependencies of libzlib displayed above
  │  │  ├─ pixman 0.46.4 [required: >=0.44.2,<1.0a0]
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ xorg-libice 1.1.2 [required: >=1.1.2,<2.0a0]
  │  │  │  └─ dependencies of xorg-libice displayed above
  │  │  ├─ xorg-libsm 1.2.6 [required: >=1.2.5,<2.0a0]
  │  │  │  └─ dependencies of xorg-libsm displayed above
  │  │  ├─ xorg-libx11 1.8.13 [required: >=1.8.11,<2.0a0]
  │  │  │  └─ dependencies of xorg-libx11 displayed above
  │  │  ├─ xorg-libxext 1.3.7 [required: >=1.3.6,<2.0a0]
  │  │  │  └─ dependencies of xorg-libxext displayed above
  │  │  └─ xorg-libxrender 0.9.12 [required: >=0.9.12,<0.10.0a0]
  │  │     └─ dependencies of xorg-libxrender displayed above
  │  ├─ libexpat 2.8.5 [required: >=2.7.5,<3.0a0]
  │  │  └─ dependencies of libexpat displayed above
  │  ├─ libfreetype 2.14.3 [required: >=2.14.3]
  │  │  └─ dependencies of libfreetype displayed above
  │  ├─ libfreetype6 2.14.3 [required: >=2.14.3]
  │  │  └─ dependencies of libfreetype6 displayed above
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libgd 2.3.3 [required: >=2.3.3,<2.4.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ fontconfig 2.18.3 [required: >=2.15.0,<3.0a0]
  │  │  │  └─ dependencies of fontconfig displayed above
  │  │  ├─ fonts-conda-ecosystem 1 [required: any]
  │  │  │  └─ dependencies of fonts-conda-ecosystem displayed above
  │  │  ├─ freetype 2.14.3 [required: >=2.12.1,<3.0a0]
  │  │  │  └─ dependencies of freetype displayed above
  │  │  ├─ icu 75.1 [required: >=75.1,<76.0a0]
  │  │  │  └─ dependencies of icu displayed above
  │  │  ├─ libexpat 2.8.5 [required: >=2.6.4,<3.0a0]
  │  │  │  └─ dependencies of libexpat displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libjpeg-turbo 3.2.0 [required: >=3.0.0,<4.0a0]
  │  │  │  └─ dependencies of libjpeg-turbo displayed above
  │  │  ├─ libpng 1.6.58 [required: >=1.6.45,<1.7.0a0]
  │  │  │  └─ dependencies of libpng displayed above
  │  │  ├─ libtiff 4.7.2 [required: >=4.7.0,<4.8.0a0]
  │  │  │  └─ dependencies of libtiff displayed above
  │  │  ├─ libwebp-base 1.6.0 [required: >=1.5.0,<2.0a0]
  │  │  │  └─ dependencies of libwebp-base displayed above
  │  │  └─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │     └─ dependencies of libzlib displayed above
  │  ├─ libgl 1.7.0 [required: >=1.7.0,<2.0a0]
  │  │  └─ dependencies of libgl displayed above
  │  ├─ libglib 2.90.0 [required: >=2.86.4,<3.0a0]
  │  │  └─ dependencies of libglib displayed above
  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  └─ dependencies of libiconv displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  └─ dependencies of libzlib displayed above
  │  ├─ pango 1.56.4 [required: >=1.56.4,<2.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ cairo 1.18.4 [required: >=1.18.4,<2.0a0]
  │  │  │  └─ dependencies of cairo displayed above
  │  │  ├─ fontconfig 2.18.3 [required: >=2.15.0,<3.0a0]
  │  │  │  └─ dependencies of fontconfig displayed above
  │  │  ├─ fonts-conda-ecosystem 1 [required: any]
  │  │  │  └─ dependencies of fonts-conda-ecosystem displayed above
  │  │  ├─ fribidi 1.0.17 [required: >=1.0.10,<2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │     └─ dependencies of libgcc displayed above
  │  │  ├─ harfbuzz 12.2.0 [required: >=11.0.1]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ cairo 1.18.4 [required: >=1.18.4,<2.0a0]
  │  │  │  │  └─ dependencies of cairo displayed above
  │  │  │  ├─ graphite2 1.3.15 [required: >=1.3.14,<2.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  ├─ icu 75.1 [required: >=75.1,<76.0a0]
  │  │  │  │  └─ dependencies of icu displayed above
  │  │  │  ├─ libexpat 2.8.5 [required: >=2.7.1,<3.0a0]
  │  │  │  │  └─ dependencies of libexpat displayed above
  │  │  │  ├─ libfreetype 2.14.3 [required: >=2.14.1]
  │  │  │  │  └─ dependencies of libfreetype displayed above
  │  │  │  ├─ libfreetype6 2.14.3 [required: >=2.14.1]
  │  │  │  │  └─ dependencies of libfreetype6 displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libglib 2.90.0 [required: >=2.86.1,<3.0a0]
  │  │  │  │  └─ dependencies of libglib displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │     └─ dependencies of libzlib displayed above
  │  │  ├─ libexpat 2.8.5 [required: >=2.7.0,<3.0a0]
  │  │  │  └─ dependencies of libexpat displayed above
  │  │  ├─ libfreetype 2.14.3 [required: >=2.13.3]
  │  │  │  └─ dependencies of libfreetype displayed above
  │  │  ├─ libfreetype6 2.14.3 [required: >=2.13.3]
  │  │  │  └─ dependencies of libfreetype6 displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libglib 2.90.0 [required: >=2.84.2,<3.0a0]
  │  │  │  └─ dependencies of libglib displayed above
  │  │  ├─ libpng 1.6.58 [required: >=1.6.49,<1.7.0a0]
  │  │  │  └─ dependencies of libpng displayed above
  │  │  └─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │     └─ dependencies of libzlib displayed above
  │  ├─ qt-main 5.15.15 [required: >=5.15.15,<5.16.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ alsa-lib 1.2.16.1 [required: >=1.2.14,<1.3.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │     └─ dependencies of libgcc displayed above
  │  │  ├─ dbus 1.16.2 [required: >=1.16.2,<2.0a0]
  │  │  │  └─ dependencies of dbus displayed above
  │  │  ├─ fontconfig 2.18.3 [required: >=2.15.0,<3.0a0]
  │  │  │  └─ dependencies of fontconfig displayed above
  │  │  ├─ fonts-conda-ecosystem 1 [required: any]
  │  │  │  └─ dependencies of fonts-conda-ecosystem displayed above
  │  │  ├─ gst-plugins-base 1.24.11 [required: >=1.24.11,<1.25.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ alsa-lib 1.2.16.1 [required: >=1.2.14,<1.3.0a0]
  │  │  │  │  └─ dependencies of alsa-lib displayed above
  │  │  │  ├─ gstreamer 1.24.11 [required: 1.24.11, hc37bda9_0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ glib 2.90.0 [required: >=2.84.1,<3.0a0]
  │  │  │  │  │  ├─ python 3.13.15 [required: *]
  │  │  │  │  │  ├─ packaging 26.3 [required: any]
  │  │  │  │  │  │  └─ dependencies of packaging displayed above
  │  │  │  │  │  ├─ libglib 2.90.0 [required: ==2.90.0, h569388d_0]
  │  │  │  │  │  │  └─ dependencies of libglib displayed above
  │  │  │  │  │  └─ glib-tools 2.90.0 [required: ==2.90.0, h3d503d9_0]
  │  │  │  │  │     ├─ libglib 2.90.0 [required: ==2.90.0, h569388d_0]
  │  │  │  │  │     │  └─ dependencies of libglib displayed above
  │  │  │  │  │     ├─ libffi 3.7.0 [required: any]
  │  │  │  │  │     │  └─ dependencies of libffi displayed above
  │  │  │  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │  │  │     └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libglib 2.90.0 [required: >=2.84.1,<3.0a0]
  │  │  │  │  │  └─ dependencies of libglib displayed above
  │  │  │  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  │  │  │  └─ dependencies of libiconv displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=13]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │     └─ dependencies of libzlib displayed above
  │  │  │  ├─ libdrm 2.4.134 [required: >=2.4.124,<2.5.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libpciaccess 0.19 [required: >=0.19,<0.20.0a0]
  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │     └─ libgcc 16.2.0 [required: >=14]
  │  │  │  │        └─ dependencies of libgcc displayed above
  │  │  │  ├─ libegl 1.7.0 [required: >=1.7.0,<2.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libglvnd 1.7.0 [required: 1.7.0, ha4b6fd6_5]
  │  │  │  │     └─ dependencies of libglvnd displayed above
  │  │  │  ├─ libexpat 2.8.5 [required: >=2.7.0,<3.0a0]
  │  │  │  │  └─ dependencies of libexpat displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libgl 1.7.0 [required: >=1.7.0,<2.0a0]
  │  │  │  │  └─ dependencies of libgl displayed above
  │  │  │  ├─ libglib 2.90.0 [required: >=2.84.1,<3.0a0]
  │  │  │  │  └─ dependencies of libglib displayed above
  │  │  │  ├─ libogg 1.3.5 [required: >=1.3.5,<1.4.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  ├─ libopus 1.6.1 [required: >=1.5.2,<2.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  ├─ libpng 1.6.58 [required: >=1.6.47,<1.7.0a0]
  │  │  │  │  └─ dependencies of libpng displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libvorbis 1.3.7 [required: >=1.3.7,<1.4.0a0]
  │  │  │  │  ├─ libogg 1.3.5 [required: >=1.3.5,<1.4.0a0]
  │  │  │  │  │  └─ dependencies of libogg displayed above
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │  │  │  └─ dependencies of libxcb displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  ├─ xorg-libx11 1.8.13 [required: >=1.8.12,<2.0a0]
  │  │  │  │  └─ dependencies of xorg-libx11 displayed above
  │  │  │  ├─ xorg-libxau 1.0.12 [required: >=1.0.12,<2.0a0]
  │  │  │  │  └─ dependencies of xorg-libxau displayed above
  │  │  │  ├─ xorg-libxdamage 1.1.6 [required: >=1.1.6,<2.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ xorg-libx11 1.8.13 [required: >=1.8.10,<2.0a0]
  │  │  │  │  │  └─ dependencies of xorg-libx11 displayed above
  │  │  │  │  ├─ xorg-libxext 1.3.7 [required: >=1.3.6,<2.0a0]
  │  │  │  │  │  └─ dependencies of xorg-libxext displayed above
  │  │  │  │  └─ xorg-libxfixes 6.0.2 [required: >=6.0.1,<7.0a0]
  │  │  │  │     └─ dependencies of xorg-libxfixes displayed above
  │  │  │  ├─ xorg-libxext 1.3.7 [required: >=1.3.6,<2.0a0]
  │  │  │  │  └─ dependencies of xorg-libxext displayed above
  │  │  │  ├─ xorg-libxfixes 6.0.2 [required: >=6.0.1,<7.0a0]
  │  │  │  │  └─ dependencies of xorg-libxfixes displayed above
  │  │  │  ├─ xorg-libxrender 0.9.12 [required: >=0.9.12,<0.10.0a0]
  │  │  │  │  └─ dependencies of xorg-libxrender displayed above
  │  │  │  ├─ xorg-libxshmfence 1.3.3 [required: >=1.3.3,<2.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  └─ xorg-libxxf86vm 1.1.7 [required: >=1.1.6,<2.0a0]
  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │     ├─ xorg-libx11 1.8.13 [required: >=1.8.12,<2.0a0]
  │  │  │     │  └─ dependencies of xorg-libx11 displayed above
  │  │  │     └─ xorg-libxext 1.3.7 [required: >=1.3.6,<2.0a0]
  │  │  │        └─ dependencies of xorg-libxext displayed above
  │  │  ├─ gstreamer 1.24.11 [required: >=1.24.11,<1.25.0a0]
  │  │  │  └─ dependencies of gstreamer displayed above
  │  │  ├─ harfbuzz 12.2.0 [required: >=12.1.0]
  │  │  │  └─ dependencies of harfbuzz displayed above
  │  │  ├─ icu 75.1 [required: >=75.1,<76.0a0]
  │  │  │  └─ dependencies of icu displayed above
  │  │  ├─ krb5 1.21.3 [required: >=1.21.3,<1.22.0a0]
  │  │  │  └─ dependencies of krb5 displayed above
  │  │  ├─ libclang-cpp21.1 21.1.8 [required: >=21.1.3,<21.2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libllvm21 21.1.8 [required: >=21.1.8,<21.2.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libxml2 2.15.1 [required: any]
  │  │  │  │  │  └─ dependencies of libxml2 displayed above
  │  │  │  │  ├─ libxml2-16 2.15.1 [required: >=2.14.6]
  │  │  │  │  │  └─ dependencies of libxml2-16 displayed above
  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │  │     └─ dependencies of zstd displayed above
  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  ├─ libclang13 22.1.8 [required: >=21.1.3]
  │  │  │  ├─ libclang-cpp22.1 22.1.8 [required: ==22.1.8, default_h12ff6da_7]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  ├─ libxml2 2.15.1 [required: any]
  │  │  │  │  │  └─ dependencies of libxml2 displayed above
  │  │  │  │  ├─ libxml2-16 2.15.1 [required: >=2.14.6]
  │  │  │  │  │  └─ dependencies of libxml2-16 displayed above
  │  │  │  │  ├─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │  │  │  └─ dependencies of zstd displayed above
  │  │  │  │  └─ libllvm22 22.1.8 [required: >=22.1.8,<22.2.0a0]
  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │  │     ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │     │  └─ dependencies of libstdcxx displayed above
  │  │  │  │     ├─ libxml2 2.15.1 [required: any]
  │  │  │  │     │  └─ dependencies of libxml2 displayed above
  │  │  │  │     ├─ libxml2-16 2.15.1 [required: >=2.14.6]
  │  │  │  │     │  └─ dependencies of libxml2-16 displayed above
  │  │  │  │     ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │     │  └─ dependencies of libzlib displayed above
  │  │  │  │     └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │  │        └─ dependencies of zstd displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  ├─ libxml2 2.15.1 [required: any]
  │  │  │  │  └─ dependencies of libxml2 displayed above
  │  │  │  ├─ libxml2-16 2.15.1 [required: >=2.14.6]
  │  │  │  │  └─ dependencies of libxml2-16 displayed above
  │  │  │  ├─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │  │  └─ dependencies of zstd displayed above
  │  │  │  └─ libllvm22 22.1.8 [required: >=22.1.8,<22.2.0a0]
  │  │  │     └─ dependencies of libllvm22 displayed above
  │  │  ├─ libcups 2.3.3 [required: >=2.3.3,<2.4.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ krb5 1.21.3 [required: >=1.21.3,<1.22.0a0]
  │  │  │  │  └─ dependencies of krb5 displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=13]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │     └─ dependencies of libzlib displayed above
  │  │  ├─ libdrm 2.4.134 [required: >=2.4.125,<2.5.0a0]
  │  │  │  └─ dependencies of libdrm displayed above
  │  │  ├─ libegl 1.7.0 [required: >=1.7.0,<2.0a0]
  │  │  │  └─ dependencies of libegl displayed above
  │  │  ├─ libevent 2.1.12 [required: >=2.1.12,<2.1.13.0a0]
  │  │  │  └─ dependencies of libevent displayed above
  │  │  ├─ libexpat 2.8.5 [required: >=2.7.1,<3.0a0]
  │  │  │  └─ dependencies of libexpat displayed above
  │  │  ├─ libfreetype 2.14.3 [required: >=2.14.1]
  │  │  │  └─ dependencies of libfreetype displayed above
  │  │  ├─ libfreetype6 2.14.3 [required: >=2.14.1]
  │  │  │  └─ dependencies of libfreetype6 displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libgl 1.7.0 [required: >=1.7.0,<2.0a0]
  │  │  │  └─ dependencies of libgl displayed above
  │  │  ├─ libglib 2.90.0 [required: >=2.86.0,<3.0a0]
  │  │  │  └─ dependencies of libglib displayed above
  │  │  ├─ libjpeg-turbo 3.2.0 [required: >=3.1.0,<4.0a0]
  │  │  │  └─ dependencies of libjpeg-turbo displayed above
  │  │  ├─ libllvm21 21.1.8 [required: >=21.1.3,<21.2.0a0]
  │  │  │  └─ dependencies of libllvm21 displayed above
  │  │  ├─ libpng 1.6.58 [required: >=1.6.50,<1.7.0a0]
  │  │  │  └─ dependencies of libpng displayed above
  │  │  ├─ libpq 18.1 [required: >=18.0,<19.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ icu 75.1 [required: >=75.1,<76.0a0]
  │  │  │  │  └─ dependencies of icu displayed above
  │  │  │  ├─ krb5 1.21.3 [required: >=1.21.3,<1.22.0a0]
  │  │  │  │  └─ dependencies of krb5 displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ openldap 2.6.10 [required: >=2.6.10,<2.7.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ cyrus-sasl 2.1.28 [required: >=2.1.27,<3.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ krb5 1.21.3 [required: >=1.21.3,<1.22.0a0]
  │  │  │  │  │  │  └─ dependencies of krb5 displayed above
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ libntlm 1.8 [required: >=1.8,<2.0a0]
  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=13]
  │  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  ├─ libxcrypt 4.4.38 [required: >=4.4.36]
  │  │  │  │  │  │  └─ dependencies of libxcrypt displayed above
  │  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.0,<4.0a0]
  │  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  │  ├─ krb5 1.21.3 [required: >=1.21.3,<1.22.0a0]
  │  │  │  │  │  └─ dependencies of krb5 displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=13]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.0,<4.0a0]
  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  └─ openssl 3.6.4 [required: >=3.5.4,<4.0a0]
  │  │  │     └─ dependencies of openssl displayed above
  │  │  ├─ libsqlite 3.53.4 [required: >=3.50.4,<4.0a0]
  │  │  │  └─ dependencies of libsqlite displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=13]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │  │  └─ dependencies of libxcb displayed above
  │  │  ├─ libxkbcommon 1.13.2 [required: >=1.12.0,<2.0a0]
  │  │  │  ├─ xkeyboard-config 2.48 [required: any]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ xorg-libx11 1.8.13 [required: >=1.8.13,<2.0a0]
  │  │  │  │     └─ dependencies of xorg-libx11 displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │  │  │  └─ dependencies of libxcb displayed above
  │  │  │  ├─ xorg-libxau 1.0.12 [required: >=1.0.12,<2.0a0]
  │  │  │  │  └─ dependencies of xorg-libxau displayed above
  │  │  │  ├─ libxml2 2.15.1 [required: any]
  │  │  │  │  └─ dependencies of libxml2 displayed above
  │  │  │  └─ libxml2-16 2.15.1 [required: >=2.14.6]
  │  │  │     └─ dependencies of libxml2-16 displayed above
  │  │  ├─ libxml2 2.15.1 [required: any]
  │  │  │  └─ dependencies of libxml2 displayed above
  │  │  ├─ libxml2-16 2.15.1 [required: >=2.14.6]
  │  │  │  └─ dependencies of libxml2-16 displayed above
  │  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  └─ dependencies of libzlib displayed above
  │  │  ├─ nspr 4.41 [required: >=4.37,<5.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  ├─ nss 3.118 [required: >=3.117,<4.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libsqlite 3.53.4 [required: >=3.51.0,<4.0a0]
  │  │  │  │  └─ dependencies of libsqlite displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  └─ nspr 4.41 [required: >=4.38,<5.0a0]
  │  │  │     └─ dependencies of nspr displayed above
  │  │  ├─ openssl 3.6.4 [required: >=3.5.4,<4.0a0]
  │  │  │  └─ dependencies of openssl displayed above
  │  │  ├─ pulseaudio-client 17.0 [required: >=17.0,<17.1.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ dbus 1.16.2 [required: >=1.16.2,<2.0a0]
  │  │  │  │  └─ dependencies of dbus displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libglib 2.90.0 [required: >=2.90.0,<3.0a0]
  │  │  │  │  └─ dependencies of libglib displayed above
  │  │  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  │  │  └─ dependencies of libiconv displayed above
  │  │  │  ├─ libsndfile 1.2.2 [required: >=1.2.2,<1.3.0a0]
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ mpg123 1.34.1 [required: >=1.34.1,<1.35.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libflac 1.5.0 [required: >=1.5.0,<1.6.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  │  │  │  │  └─ dependencies of libiconv displayed above
  │  │  │  │  │  ├─ libogg 1.3.5 [required: >=1.3.5,<1.4.0a0]
  │  │  │  │  │  │  └─ dependencies of libogg displayed above
  │  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ lame 4.0 [required: >=4.0,<4.1.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  └─ mpg123 1.34.1 [required: >=1.34.1,<1.35.0a0]
  │  │  │  │  │     └─ dependencies of mpg123 displayed above
  │  │  │  │  ├─ libogg 1.3.5 [required: >=1.3.5,<1.4.0a0]
  │  │  │  │  │  └─ dependencies of libogg displayed above
  │  │  │  │  ├─ libopus 1.6.1 [required: >=1.6.1,<2.0a0]
  │  │  │  │  │  └─ dependencies of libopus displayed above
  │  │  │  │  └─ libvorbis 1.3.7 [required: >=1.3.7,<1.4.0a0]
  │  │  │  │     └─ dependencies of libvorbis displayed above
  │  │  │  ├─ libsystemd0 262.2 [required: >=257.13]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libcap 2.78 [required: >=2.78,<2.79.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  └─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │  │     └─ dependencies of libxcb displayed above
  │  │  ├─ xcb-util 0.4.1 [required: >=0.4.1,<0.5.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │  │     └─ dependencies of libxcb displayed above
  │  │  ├─ xcb-util-image 0.4.0 [required: >=0.4.0,<0.5.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │  │  │  └─ dependencies of libxcb displayed above
  │  │  │  └─ xcb-util 0.4.1 [required: >=0.4.1,<0.5.0a0]
  │  │  │     └─ dependencies of xcb-util displayed above
  │  │  ├─ xcb-util-keysyms 0.4.1 [required: >=0.4.1,<0.5.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │  │     └─ dependencies of libxcb displayed above
  │  │  ├─ xcb-util-renderutil 0.3.10 [required: >=0.3.10,<0.4.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │  │     └─ dependencies of libxcb displayed above
  │  │  ├─ xcb-util-wm 0.4.2 [required: >=0.4.2,<0.5.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │  │     └─ dependencies of libxcb displayed above
  │  │  ├─ xorg-libice 1.1.2 [required: >=1.1.2,<2.0a0]
  │  │  │  └─ dependencies of xorg-libice displayed above
  │  │  ├─ xorg-libsm 1.2.6 [required: >=1.2.6,<2.0a0]
  │  │  │  └─ dependencies of xorg-libsm displayed above
  │  │  ├─ xorg-libx11 1.8.13 [required: >=1.8.12,<2.0a0]
  │  │  │  └─ dependencies of xorg-libx11 displayed above
  │  │  ├─ xorg-libxdamage 1.1.6 [required: >=1.1.6,<2.0a0]
  │  │  │  └─ dependencies of xorg-libxdamage displayed above
  │  │  ├─ xorg-libxext 1.3.7 [required: >=1.3.6,<2.0a0]
  │  │  │  └─ dependencies of xorg-libxext displayed above
  │  │  ├─ xorg-libxxf86vm 1.1.7 [required: >=1.1.6,<2.0a0]
  │  │  │  └─ dependencies of xorg-libxxf86vm displayed above
  │  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │     └─ dependencies of zstd displayed above
  │  ├─ readline 8.3 [required: >=8.3,<9.0a0]
  │  │  └─ dependencies of readline displayed above
  │  ├─ xorg-libx11 1.8.13 [required: >=1.8.13,<2.0a0]
  │  │  └─ dependencies of xorg-libx11 displayed above
  │  ├─ xorg-libxdamage 1.1.6 [required: >=1.1.6,<2.0a0]
  │  │  └─ dependencies of xorg-libxdamage displayed above
  │  ├─ xorg-libxfixes 6.0.2 [required: >=6.0.2,<7.0a0]
  │  │  └─ dependencies of xorg-libxfixes displayed above
  │  └─ xorg-libxxf86vm 1.1.7 [required: >=1.1.7,<2.0a0]
  │     └─ dependencies of xorg-libxxf86vm displayed above
  ├─ hdf5 1.14.6 [required: >=1.14.6,<1.14.7.0a0]
  │  └─ dependencies of hdf5 displayed above
  ├─ suitesparse 7.10.1 [required: >=7.10.1,<8.0a0]
  │  └─ dependencies of suitesparse displayed above
  ├─ zlib 1.3.2 [required: any]
  │  └─ dependencies of zlib displayed above
  ├─ bzip2 1.0.8 [required: >=1.0.8,<2.0a0]
  │  └─ dependencies of bzip2 displayed above
  ├─ portaudio 19.7.0 [required: >=19.7.0,<19.8.0a0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ alsa-lib 1.2.16.1 [required: >=1.2.12,<1.3.0a0]
  │  │  └─ dependencies of alsa-lib displayed above
  │  ├─ libgcc 16.2.0 [required: >=13]
  │  │  └─ dependencies of libgcc displayed above
  │  └─ libstdcxx 16.2.0 [required: >=13]
  │     └─ dependencies of libstdcxx displayed above
  ├─ libsndfile 1.2.2 [required: >=1.2.2,<1.3.0a0]
  │  └─ dependencies of libsndfile displayed above
  ├─ qscintilla2 2.14.1 [required: >=2.14.1,<2.15.0a0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libegl 1.7.0 [required: >=1.7.0,<2.0a0]
  │  │  └─ dependencies of libegl displayed above
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libgl 1.7.0 [required: >=1.7.0,<2.0a0]
  │  │  └─ dependencies of libgl displayed above
  │  ├─ libopengl 1.7.0 [required: >=1.7.0,<2.0a0]
  │  │  └─ dependencies of libopengl displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ pyqt 5.15.11 [required: >=5.15.11,<5.16.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libegl 1.7.0 [required: >=1.7.0,<2.0a0]
  │  │  │  └─ dependencies of libegl displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libgl 1.7.0 [required: >=1.7.0,<2.0a0]
  │  │  │  └─ dependencies of libgl displayed above
  │  │  ├─ libopengl 1.7.0 [required: >=1.7.0,<2.0a0]
  │  │  │  └─ dependencies of libopengl displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ pyqt5-sip 12.17.0 [required: 12.17.0, py313h7033f15_2]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ packaging 26.3 [required: any]
  │  │  │  │  └─ dependencies of packaging displayed above
  │  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  │  ├─ sip 6.10.0 [required: any]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ packaging 26.3 [required: any]
  │  │  │  │  │  └─ dependencies of packaging displayed above
  │  │  │  │  ├─ ply 3.11 [required: any]
  │  │  │  │  │  └─ python 3.13.15 [required: >=3.9]
  │  │  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  │  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  │  │  ├─ setuptools 84.0.0 [required: any]
  │  │  │  │  │  └─ dependencies of setuptools displayed above
  │  │  │  │  └─ tomli 2.4.1 [required: any]
  │  │  │  │     └─ dependencies of tomli displayed above
  │  │  │  └─ toml 0.10.2 [required: any]
  │  │  │     └─ python 3.13.15 [required: any]
  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  ├─ qt-main 5.15.15 [required: >=5.15.15,<5.16.0a0]
  │  │  │  └─ dependencies of qt-main displayed above
  │  │  ├─ sip 6.10.0 [required: >=6.10.0,<6.11.0a0]
  │  │  │  └─ dependencies of sip displayed above
  │  │  ├─ xcb-util 0.4.1 [required: >=0.4.1,<0.5.0a0]
  │  │  │  └─ dependencies of xcb-util displayed above
  │  │  ├─ xcb-util-image 0.4.0 [required: >=0.4.0,<0.5.0a0]
  │  │  │  └─ dependencies of xcb-util-image displayed above
  │  │  ├─ xcb-util-keysyms 0.4.1 [required: >=0.4.1,<0.5.0a0]
  │  │  │  └─ dependencies of xcb-util-keysyms displayed above
  │  │  ├─ xcb-util-renderutil 0.3.10 [required: >=0.3.10,<0.4.0a0]
  │  │  │  └─ dependencies of xcb-util-renderutil displayed above
  │  │  ├─ xcb-util-wm 0.4.2 [required: >=0.4.2,<0.5.0a0]
  │  │  │  └─ dependencies of xcb-util-wm displayed above
  │  │  ├─ xorg-libice 1.1.2 [required: >=1.1.2,<2.0a0]
  │  │  │  └─ dependencies of xorg-libice displayed above
  │  │  ├─ xorg-libsm 1.2.6 [required: >=1.2.6,<2.0a0]
  │  │  │  └─ dependencies of xorg-libsm displayed above
  │  │  ├─ xorg-libx11 1.8.13 [required: >=1.8.12,<2.0a0]
  │  │  │  └─ dependencies of xorg-libx11 displayed above
  │  │  ├─ xorg-libxcomposite 0.4.7 [required: >=0.4.6,<1.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ xorg-libx11 1.8.13 [required: >=1.8.12,<2.0a0]
  │  │  │  │  └─ dependencies of xorg-libx11 displayed above
  │  │  │  └─ xorg-libxfixes 6.0.2 [required: >=6.0.2,<7.0a0]
  │  │  │     └─ dependencies of xorg-libxfixes displayed above
  │  │  ├─ xorg-libxdamage 1.1.6 [required: >=1.1.6,<2.0a0]
  │  │  │  └─ dependencies of xorg-libxdamage displayed above
  │  │  ├─ xorg-libxext 1.3.7 [required: >=1.3.6,<2.0a0]
  │  │  │  └─ dependencies of xorg-libxext displayed above
  │  │  └─ xorg-libxxf86vm 1.1.7 [required: >=1.1.6,<2.0a0]
  │  │     └─ dependencies of xorg-libxxf86vm displayed above
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ qt-main 5.15.15 [required: >=5.15.15,<5.16.0a0]
  │  │  └─ dependencies of qt-main displayed above
  │  ├─ sip 6.10.0 [required: >=6.10.0,<6.11.0a0]
  │  │  └─ dependencies of sip displayed above
  │  ├─ xcb-util 0.4.1 [required: >=0.4.1,<0.5.0a0]
  │  │  └─ dependencies of xcb-util displayed above
  │  ├─ xcb-util-image 0.4.0 [required: >=0.4.0,<0.5.0a0]
  │  │  └─ dependencies of xcb-util-image displayed above
  │  ├─ xcb-util-keysyms 0.4.1 [required: >=0.4.1,<0.5.0a0]
  │  │  └─ dependencies of xcb-util-keysyms displayed above
  │  ├─ xcb-util-renderutil 0.3.10 [required: >=0.3.10,<0.4.0a0]
  │  │  └─ dependencies of xcb-util-renderutil displayed above
  │  ├─ xcb-util-wm 0.4.2 [required: >=0.4.2,<0.5.0a0]
  │  │  └─ dependencies of xcb-util-wm displayed above
  │  ├─ xorg-libice 1.1.2 [required: >=1.1.2,<2.0a0]
  │  │  └─ dependencies of xorg-libice displayed above
  │  ├─ xorg-libsm 1.2.6 [required: >=1.2.6,<2.0a0]
  │  │  └─ dependencies of xorg-libsm displayed above
  │  ├─ xorg-libx11 1.8.13 [required: >=1.8.12,<2.0a0]
  │  │  └─ dependencies of xorg-libx11 displayed above
  │  ├─ xorg-libxcomposite 0.4.7 [required: >=0.4.6,<1.0a0]
  │  │  └─ dependencies of xorg-libxcomposite displayed above
  │  ├─ xorg-libxdamage 1.1.6 [required: >=1.1.6,<2.0a0]
  │  │  └─ dependencies of xorg-libxdamage displayed above
  │  ├─ xorg-libxext 1.3.7 [required: >=1.3.6,<2.0a0]
  │  │  └─ dependencies of xorg-libxext displayed above
  │  └─ xorg-libxxf86vm 1.1.7 [required: >=1.1.6,<2.0a0]
  │     └─ dependencies of xorg-libxxf86vm displayed above
  ├─ qhull 2020.2 [required: >=2020.2,<2020.3.0a0]
  │  └─ dependencies of qhull displayed above
  ├─ graphicsmagick 1.3.46 [required: >=1.3.46,<2.0a0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ _openmp_mutex 4.5 [required: >=4.5]
  │  │  └─ dependencies of _openmp_mutex displayed above
  │  ├─ bzip2 1.0.8 [required: >=1.0.8,<2.0a0]
  │  │  └─ dependencies of bzip2 displayed above
  │  ├─ freetype 2.14.3 [required: any]
  │  │  └─ dependencies of freetype displayed above
  │  ├─ ghostscript 10.08.0 [required: any]
  │  │  └─ dependencies of ghostscript displayed above
  │  ├─ libfreetype 2.14.3 [required: >=2.14.1]
  │  │  └─ dependencies of libfreetype displayed above
  │  ├─ libfreetype6 2.14.3 [required: >=2.14.1]
  │  │  └─ dependencies of libfreetype6 displayed above
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libjpeg-turbo 3.2.0 [required: >=3.1.0,<4.0a0]
  │  │  └─ dependencies of libjpeg-turbo displayed above
  │  ├─ liblzma 5.8.3 [required: >=5.8.1,<6.0a0]
  │  │  └─ dependencies of liblzma displayed above
  │  ├─ liblzma-devel 5.8.3 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ liblzma 5.8.3 [required: 5.8.3, hb03c661_1]
  │  │     └─ dependencies of liblzma displayed above
  │  ├─ libpng 1.6.58 [required: >=1.6.50,<1.7.0a0]
  │  │  └─ dependencies of libpng displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ libtiff 4.7.2 [required: >=4.7.1,<4.8.0a0]
  │  │  └─ dependencies of libtiff displayed above
  │  ├─ libwebp 1.6.0 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ giflib 5.2.2 [required: >=5.2.2,<5.3.0a0]
  │  │  │  └─ dependencies of giflib displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libjpeg-turbo 3.2.0 [required: >=3.1.0,<4.0a0]
  │  │  │  └─ dependencies of libjpeg-turbo displayed above
  │  │  ├─ libpng 1.6.58 [required: >=1.6.50,<1.7.0a0]
  │  │  │  └─ dependencies of libpng displayed above
  │  │  ├─ libtiff 4.7.2 [required: >=4.7.0,<4.8.0a0]
  │  │  │  └─ dependencies of libtiff displayed above
  │  │  └─ libwebp-base 1.6.0 [required: >=1.6.0,<2.0a0]
  │  │     └─ dependencies of libwebp-base displayed above
  │  ├─ libwebp-base 1.6.0 [required: >=1.6.0,<2.0a0]
  │  │  └─ dependencies of libwebp-base displayed above
  │  ├─ libxml2 2.15.1 [required: any]
  │  │  └─ dependencies of libxml2 displayed above
  │  ├─ libxml2-16 2.15.1 [required: >=2.14.6]
  │  │  └─ dependencies of libxml2-16 displayed above
  │  ├─ libxml2-devel 2.15.1 [required: any]
  │  │  └─ dependencies of libxml2-devel displayed above
  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  └─ dependencies of libzlib displayed above
  │  ├─ xorg-libice 1.1.2 [required: any]
  │  │  └─ dependencies of xorg-libice displayed above
  │  ├─ xorg-libsm 1.2.6 [required: >=1.2.6,<2.0a0]
  │  │  └─ dependencies of xorg-libsm displayed above
  │  ├─ xorg-libx11 1.8.13 [required: any]
  │  │  └─ dependencies of xorg-libx11 displayed above
  │  ├─ xorg-libxau 1.0.12 [required: >=1.0.12,<2.0a0]
  │  │  └─ dependencies of xorg-libxau displayed above
  │  ├─ xorg-libxdmcp 1.1.5 [required: >=1.1.5,<2.0a0]
  │  │  └─ dependencies of xorg-libxdmcp displayed above
  │  ├─ xorg-libxext 1.3.7 [required: >=1.3.6,<2.0a0]
  │  │  └─ dependencies of xorg-libxext displayed above
  │  ├─ zlib 1.3.2 [required: any]
  │  │  └─ dependencies of zlib displayed above
  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │     └─ dependencies of zstd displayed above
  ├─ icu 75.1 [required: >=75.1,<76.0a0]
  │  └─ dependencies of icu displayed above
  ├─ ncurses 6.6 [required: >=6.5,<7.0a0]
  │  └─ dependencies of ncurses displayed above
  ├─ liblzma-devel 5.8.3 [required: any]
  │  └─ dependencies of liblzma-devel displayed above
  ├─ libxml2-devel 2.15.1 [required: any]
  │  └─ dependencies of libxml2-devel displayed above
  ├─ libpng 1.6.58 [required: >=1.6.55,<1.7.0a0]
  │  └─ dependencies of libpng displayed above
  ├─ glib 2.90.0 [required: any]
  │  └─ dependencies of glib displayed above
  ├─ qt-main 5.15.15 [required: >=5.15.15,<5.16.0a0]
  │  └─ dependencies of qt-main displayed above
  ├─ openssl 3.6.4 [required: >=3.5.5,<4.0a0]
  │  └─ dependencies of openssl displayed above
  ├─ libglu 9.0.3 [required: >=9.0.3,<9.1.0a0]
  │  └─ dependencies of libglu displayed above
  ├─ libgfortran5 16.2.0 [required: >=14.3.0]
  │  └─ dependencies of libgfortran5 displayed above
  ├─ libgfortran 16.2.0 [required: any]
  │  └─ dependencies of libgfortran displayed above
  ├─ libgcc 16.2.0 [required: >=14]
  │  └─ dependencies of libgcc displayed above
  ├─ libstdcxx 16.2.0 [required: >=14]
  │  └─ dependencies of libstdcxx displayed above
  ├─ _openmp_mutex 4.5 [required: >=4.5]
  │  └─ dependencies of _openmp_mutex displayed above
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ liblapack 3.11.0 [required: >=3.9.0,<4.0a0]
  │  └─ dependencies of liblapack displayed above
  ├─ xorg-libxext 1.3.7 [required: >=1.3.7,<2.0a0]
  │  └─ dependencies of xorg-libxext displayed above
  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  └─ dependencies of libzlib displayed above
  ├─ libcurl 8.18.0 [required: >=8.18.0,<9.0a0]
  │  └─ dependencies of libcurl displayed above
  ├─ xorg-libxrender 0.9.12 [required: >=0.9.12,<0.10.0a0]
  │  └─ dependencies of xorg-libxrender displayed above
  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  └─ dependencies of libblas displayed above
  ├─ libcblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  └─ dependencies of libcblas displayed above
  ├─ liblzma 5.8.3 [required: >=5.8.2,<6.0a0]
  │  └─ dependencies of liblzma displayed above
  ├─ libglib 2.90.0 [required: >=2.86.4,<3.0a0]
  │  └─ dependencies of libglib displayed above
  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  └─ dependencies of libiconv displayed above
  ├─ xorg-libxfixes 6.0.2 [required: >=6.0.2,<7.0a0]
  │  └─ dependencies of xorg-libxfixes displayed above
  ├─ libsuitesparseconfig 7.10.1 [required: >=7.10.1,<8.0a0]
  │  └─ dependencies of libsuitesparseconfig displayed above
  ├─ libamd 3.3.3 [required: >=3.3.3,<4.0a0]
  │  └─ dependencies of libamd displayed above
  ├─ libbtf 2.3.2 [required: >=2.3.2,<3.0a0]
  │  └─ dependencies of libbtf displayed above
  ├─ libcamd 3.3.3 [required: >=3.3.3,<4.0a0]
  │  └─ dependencies of libcamd displayed above
  ├─ libccolamd 3.3.4 [required: >=3.3.4,<4.0a0]
  │  └─ dependencies of libccolamd displayed above
  ├─ libcolamd 3.3.4 [required: >=3.3.4,<4.0a0]
  │  └─ dependencies of libcolamd displayed above
  ├─ libcholmod 5.3.1 [required: >=5.3.1,<6.0a0]
  │  └─ dependencies of libcholmod displayed above
  ├─ libcxsparse 4.4.1 [required: >=4.4.1,<5.0a0]
  │  └─ dependencies of libcxsparse displayed above
  ├─ libldl 3.3.2 [required: >=3.3.2,<4.0a0]
  │  └─ dependencies of libldl displayed above
  ├─ libklu 2.3.5 [required: >=2.3.5,<3.0a0]
  │  └─ dependencies of libklu displayed above
  ├─ libumfpack 6.3.5 [required: >=6.3.5,<7.0a0]
  │  └─ dependencies of libumfpack displayed above
  ├─ libparu 1.0.0 [required: >=1.0.0,<2.0a0]
  │  └─ dependencies of libparu displayed above
  ├─ librbio 4.3.4 [required: >=4.3.4,<5.0a0]
  │  └─ dependencies of librbio displayed above
  ├─ libspex 3.2.3 [required: >=3.2.3,<4.0a0]
  │  └─ dependencies of libspex displayed above
  ├─ libspqr 4.3.4 [required: >=4.3.4,<5.0a0]
  │  └─ dependencies of libspqr displayed above
  ├─ liblapacke 3.11.0 [required: >=3.9.0,<4.0a0]
  │  ├─ libblas 3.11.0 [required: 3.11.0, 11_h4a7cf45_openblas]
  │  │  └─ dependencies of libblas displayed above
  │  ├─ libcblas 3.11.0 [required: 3.11.0, 11_h0358290_openblas]
  │  │  └─ dependencies of libcblas displayed above
  │  └─ liblapack 3.11.0 [required: 3.11.0, 11_h47877c9_openblas]
  │     └─ dependencies of liblapack displayed above
  ├─ fonts-conda-ecosystem 1 [required: any]
  │  └─ dependencies of fonts-conda-ecosystem displayed above
  ├─ alsa-lib 1.2.16.1 [required: >=1.2.15.3,<1.3.0a0]
  │  └─ dependencies of alsa-lib displayed above
  ├─ libgl 1.7.0 [required: >=1.7.0,<2.0a0]
  │  └─ dependencies of libgl displayed above
  ├─ libxml2 2.15.1 [required: any]
  │  └─ dependencies of libxml2 displayed above
  ├─ libxml2-16 2.15.1 [required: >=2.14.6]
  │  └─ dependencies of libxml2-16 displayed above
  ├─ libfreetype 2.14.3 [required: >=2.14.2]
  │  └─ dependencies of libfreetype displayed above
  ├─ libfreetype6 2.14.3 [required: >=2.14.2]
  │  └─ dependencies of libfreetype6 displayed above
  └─ xorg-libx11 1.8.13 [required: >=1.8.13,<2.0a0]
     └─ dependencies of xorg-libx11 displayed above
altair==6.3.0
  ├─ packaging 26.3 [required: any]
  │  └─ dependencies of packaging displayed above
  ├─ python 3.13.15 [required: any]
  ├─ importlib-metadata 9.0.1 [required: any]
  │  └─ dependencies of importlib-metadata displayed above
  ├─ typing_extensions 4.16.0 [required: >=4.12.0]
  │  └─ dependencies of typing_extensions displayed above
  ├─ jinja2 3.1.6 [required: any]
  │  └─ dependencies of jinja2 displayed above
  ├─ jsonschema 4.26.0 [required: >=3.0]
  │  └─ dependencies of jsonschema displayed above
  └─ narwhals 2.26.0 [required: >=2.4.0]
     └─ dependencies of narwhals displayed above
blas==2.311
  └─ blas-devel 3.11.0 [required: 3.11.0, 11*_openblas]
     ├─ libblas 3.11.0 [required: 3.11.0, 11_h4a7cf45_openblas]
     │  └─ dependencies of libblas displayed above
     ├─ libcblas 3.11.0 [required: 3.11.0, 11_h0358290_openblas]
     │  └─ dependencies of libcblas displayed above
     ├─ liblapack 3.11.0 [required: 3.11.0, 11_h47877c9_openblas]
     │  └─ dependencies of liblapack displayed above
     ├─ liblapacke 3.11.0 [required: 3.11.0, 11_h6ae95b6_openblas]
     │  └─ dependencies of liblapacke displayed above
     └─ openblas 0.3.34 [required: 0.3.34.*]
        └─ libopenblas 0.3.34 [required: ==0.3.34, pthreads_hf13c14d_2]
           └─ dependencies of libopenblas displayed above
cython==3.3.0
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ libgcc 16.2.0 [required: >=15]
  │  └─ dependencies of libgcc displayed above
  ├─ libstdcxx 16.2.0 [required: >=15]
  │  └─ dependencies of libstdcxx displayed above
  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
ipympl==0.10.0
  ├─ ipython 9.17.1 [required: <10]
  │  └─ dependencies of ipython displayed above
  ├─ ipywidgets 8.1.9 [required: >=7.6.0,<9]
  │  └─ dependencies of ipywidgets displayed above
  ├─ matplotlib-base 3.10.9 [required: >=3.5.0,<4]
  │  └─ dependencies of matplotlib-base displayed above
  ├─ numpy 2.5.3 [required: any]
  │  └─ dependencies of numpy displayed above
  ├─ pillow 12.3.0 [required: any]
  │  └─ dependencies of pillow displayed above
  ├─ python 3.13.15 [required: any]
  └─ traitlets 5.16.1 [required: <6]
     └─ dependencies of traitlets displayed above
jupyterlab-git==0.54.1
  ├─ jupyterlab-git-core 0.54.1 [required: ==0.54.1, pyhcf101f3_0]
  │  ├─ anyio 4.15.1 [required: any]
  │  │  └─ dependencies of anyio displayed above
  │  ├─ nbformat 5.11.1 [required: any]
  │  │  └─ dependencies of nbformat displayed above
  │  ├─ packaging 26.3 [required: any]
  │  │  └─ dependencies of packaging displayed above
  │  ├─ pexpect 4.9.0 [required: any]
  │  │  └─ dependencies of pexpect displayed above
  │  ├─ python 3.13.15 [required: any]
  │  ├─ traitlets 5.16.1 [required: >=5.0,<6.0]
  │  │  └─ dependencies of traitlets displayed above
  │  └─ nbdime 4.0.4 [required: >=4.0.1,<4.1]
  │     ├─ colorama 0.4.6 [required: any]
  │     │  └─ dependencies of colorama displayed above
  │     ├─ gitpython 3.1.62 [required: !=2.1.4,!=2.1.5,!=2.1.6]
  │     │  ├─ python 3.13.15 [required: any]
  │     │  ├─ gitdb 4.0.12 [required: >=4.0.1,<5]
  │     │  │  ├─ python 3.13.15 [required: >=3.9]
  │     │  │  └─ smmap 5.0.3 [required: >=3.0.1,<6]
  │     │  │     └─ python 3.13.15 [required: any]
  │     │  └─ typing_extensions 4.16.0 [required: >=3.10.0.2]
  │     │     └─ dependencies of typing_extensions displayed above
  │     ├─ jinja2 3.1.6 [required: >=2.9]
  │     │  └─ dependencies of jinja2 displayed above
  │     ├─ jupyter_server 2.21.1 [required: any]
  │     │  └─ dependencies of jupyter_server displayed above
  │     ├─ nbformat 5.11.1 [required: any]
  │     │  └─ dependencies of nbformat displayed above
  │     ├─ pygments 2.21.0 [required: any]
  │     │  └─ dependencies of pygments displayed above
  │     ├─ python 3.13.15 [required: any]
  │     ├─ requests 2.34.2 [required: any]
  │     │  └─ dependencies of requests displayed above
  │     └─ tornado 6.5.10 [required: any]
  │        └─ dependencies of tornado displayed above
  ├─ jupyter_server 2.21.1 [required: >=2.0.1,<3.0]
  │  └─ dependencies of jupyter_server displayed above
  ├─ nbdime 4.0.4 [required: any]
  │  └─ dependencies of nbdime displayed above
  ├─ python 3.13.15 [required: any]
  └─ traitlets 5.16.1 [required: >=5.0,<6.0]
     └─ dependencies of traitlets displayed above
numba==0.67.0
  ├─ python 3.13.15 [required: any]
  ├─ llvmlite 0.49.0 [required: >=0.49.0,<0.50.0a0]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  └─ dependencies of zstd displayed above
  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │     └─ dependencies of libzlib displayed above
  ├─ numpy 2.5.3 [required: >=1.25,<3]
  │  └─ dependencies of numpy displayed above
  ├─ libgcc 16.2.0 [required: >=15]
  │  └─ dependencies of libgcc displayed above
  ├─ libstdcxx 16.2.0 [required: >=15]
  │  └─ dependencies of libstdcxx displayed above
  ├─ _openmp_mutex 4.5 [required: >=4.5]
  │  └─ dependencies of _openmp_mutex displayed above
  ├─ __glibc [required: >=2.17,<3.0.a0]
  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
openpyxl==3.1.5
  ├─ et_xmlfile 2.0.0 [required: any]
  │  └─ python 3.13.15 [required: >=3.9]
  ├─ libgcc 16.2.0 [required: >=15]
  │  └─ dependencies of libgcc displayed above
  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
pytables==3.11.1
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ blosc 1.21.6 [required: >=1.21.6,<2.0a0]
  │  └─ dependencies of blosc displayed above
  ├─ bzip2 1.0.8 [required: >=1.0.8,<2.0a0]
  │  └─ dependencies of bzip2 displayed above
  ├─ c-blosc2 3.3.5 [required: >=3.3.4,<3.4.0a0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ lz4-c 1.10.0 [required: >=1.10.0,<1.11.0a0]
  │  │  └─ dependencies of lz4-c displayed above
  │  ├─ zlib-ng 2.3.3 [required: >=2.3.3,<2.4.0a0]
  │  │  └─ dependencies of zlib-ng displayed above
  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │     └─ dependencies of zstd displayed above
  ├─ hdf5 1.14.6 [required: >=1.14.6,<1.14.7.0a0]
  │  └─ dependencies of hdf5 displayed above
  ├─ libgcc 16.2.0 [required: >=15]
  │  └─ dependencies of libgcc displayed above
  ├─ libstdcxx 16.2.0 [required: >=15]
  │  └─ dependencies of libstdcxx displayed above
  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  └─ dependencies of libzlib displayed above
  ├─ numexpr 2.14.2 [required: any]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ nomkl 1.0 [required: any]
  │  ├─ numpy 2.5.3 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ numpy 2.5.3 [required: >=1.25,<3]
  │  └─ dependencies of numpy displayed above
  ├─ packaging 26.3 [required: any]
  │  └─ dependencies of packaging displayed above
  ├─ py-cpuinfo 9.0.0 [required: any]
  │  └─ python 3.13.15 [required: >=3.9]
  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  └─ typing-extensions 4.16.0 [required: >=4.4.0]
     └─ dependencies of typing-extensions displayed above
seaborn==0.13.2
  ├─ seaborn-base 0.13.2 [required: 0.13.2, pyhd8ed1ab_3]
  │  ├─ matplotlib-base 3.10.9 [required: >=3.4,!=3.6.1]
  │  │  └─ dependencies of matplotlib-base displayed above
  │  ├─ numpy 2.5.3 [required: >=1.20,!=1.24.0]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ pandas 3.0.6 [required: >=1.2]
  │  │  └─ dependencies of pandas displayed above
  │  ├─ python 3.13.15 [required: >=3.9]
  │  └─ scipy 1.18.1 [required: >=1.7]
  │     └─ dependencies of scipy displayed above
  └─ statsmodels 0.15.0 [required: >=0.12]
     └─ dependencies of statsmodels displayed above
sympy==1.14.0
  ├─ __unix [required: any]
  ├─ cpython 3.13.15 [required: any]
  │  └─ dependencies of cpython displayed above
  ├─ gmpy2 2.3.1 [required: >=2.0.8]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ mpc 1.4.0 [required: >=1.4.0,<2.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ gmp 6.3.0 [required: >=6.3.0,<7.0a0]
  │  │  │  └─ dependencies of gmp displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ mpfr 4.2.2 [required: >=4.2.2,<5.0a0]
  │  │     └─ dependencies of mpfr displayed above
  │  ├─ gmp 6.3.0 [required: >=6.3.0,<7.0a0]
  │  │  └─ dependencies of gmp displayed above
  │  └─ mpfr 4.2.2 [required: >=4.2.2,<5.0a0]
  │     └─ dependencies of mpfr displayed above
  ├─ mpmath 1.4.1 [required: >=1.1.0,<1.5]
  │  └─ dependencies of mpmath displayed above
  └─ python 3.13.15 [required: >=3.10]
xlrd==2.0.2
  └─ python 3.13.15 [required: >=3.10]
jupyterhub-singleuser==6.0.1
  ├─ __unix [required: any]
  ├─ jupyterhub-base 6.0.1 [required: ==6.0.1, pyh53cf698_0]
  │  ├─ __unix [required: any]
  │  ├─ aiodns 4.0.4 [required: any]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ pycares 5.0.1 [required: >=5.0.0,<6]
  │  │     ├─ python 3.13.15 [required: any]
  │  │     ├─ cffi 2.1.1 [required: >=1.5.0]
  │  │     │  └─ dependencies of cffi displayed above
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │     │  └─ dependencies of libgcc displayed above
  │  │     ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │     └─ c-ares 1.34.8 [required: >=1.34.8,<2.0a0]
  │  │        └─ dependencies of c-ares displayed above
  │  ├─ aiohttp 3.14.3 [required: any]
  │  │  └─ dependencies of aiohttp displayed above
  │  ├─ alembic 1.20.0 [required: >=1.4]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ sqlalchemy 2.1.1 [required: >=2.0]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  ├─ typing_extensions 4.16.0 [required: >=4.6.0]
  │  │  │  │  └─ dependencies of typing_extensions displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  ├─ mako 1.4.3 [required: any]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  ├─ importlib-metadata 9.0.1 [required: any]
  │  │  │  │  └─ dependencies of importlib-metadata displayed above
  │  │  │  └─ markupsafe 3.0.3 [required: >=0.9.2]
  │  │  │     └─ dependencies of markupsafe displayed above
  │  │  └─ typing_extensions 4.16.0 [required: >=4.12]
  │  │     └─ dependencies of typing_extensions displayed above
  │  ├─ certipy 0.2.3 [required: >=0.1.2]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ cryptography 50.0.1 [required: any]
  │  │     └─ dependencies of cryptography displayed above
  │  ├─ idna 3.20 [required: any]
  │  │  └─ dependencies of idna displayed above
  │  ├─ jinja2 3.1.6 [required: >=2.11.0]
  │  │  └─ dependencies of jinja2 displayed above
  │  ├─ jupyter_events 0.12.1 [required: >=0.11.0]
  │  │  └─ dependencies of jupyter_events displayed above
  │  ├─ oauthlib 4.0.0 [required: >=3.0]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ cryptography 50.0.1 [required: any]
  │  │  │  └─ dependencies of cryptography displayed above
  │  │  ├─ pyjwt 2.15.0 [required: >=1.0.0]
  │  │  │  └─ python 3.13.15 [required: any]
  │  │  └─ blinker 1.9.0 [required: any]
  │  │     └─ dependencies of blinker displayed above
  │  ├─ packaging 26.3 [required: any]
  │  │  └─ dependencies of packaging displayed above
  │  ├─ prometheus_client 0.26.0 [required: >=0.5.0]
  │  │  └─ dependencies of prometheus_client displayed above
  │  ├─ pydantic 2.13.5 [required: >=2]
  │  │  └─ dependencies of pydantic displayed above
  │  ├─ python 3.13.15 [required: any]
  │  ├─ python-dateutil 2.9.0.post0 [required: any]
  │  │  └─ dependencies of python-dateutil displayed above
  │  ├─ requests 2.34.2 [required: any]
  │  │  └─ dependencies of requests displayed above
  │  ├─ sqlalchemy 2.1.1 [required: >=1.4.1]
  │  │  └─ dependencies of sqlalchemy displayed above
  │  ├─ tornado 6.5.10 [required: >=6.5]
  │  │  └─ dependencies of tornado displayed above
  │  ├─ traitlets 5.16.1 [required: >=5.4]
  │  │  └─ dependencies of traitlets displayed above
  │  └─ pamela 1.2.0 [required: any]
  │     └─ python 3.13.15 [required: >=3.9]
  └─ jupyterlab 4.6.4 [required: >=3.1]
     ├─ async-lru 2.3.0 [required: >=1.0.0]
     │  ├─ python 3.13.15 [required: any]
     │  └─ typing_extensions 4.16.0 [required: >=4.0.0]
     │     └─ dependencies of typing_extensions displayed above
     ├─ httpx 0.28.1 [required: >=0.25.0,<1]
     │  └─ dependencies of httpx displayed above
     ├─ ipykernel 7.3.0 [required: >=6.5.0,!=6.30.0]
     │  └─ dependencies of ipykernel displayed above
     ├─ jinja2 3.1.6 [required: >=3.0.3]
     │  └─ dependencies of jinja2 displayed above
     ├─ jupyter-builder 1.2.3 [required: >=1.0.2]
     │  ├─ jupyter_core 5.9.1 [required: any]
     │  │  └─ dependencies of jupyter_core displayed above
     │  ├─ python 3.13.15 [required: any]
     │  ├─ tomli 2.4.1 [required: any]
     │  │  └─ dependencies of tomli displayed above
     │  └─ traitlets 5.16.1 [required: any]
     │     └─ dependencies of traitlets displayed above
     ├─ jupyter-lsp 2.3.1 [required: >=2.0.0]
     │  ├─ importlib-metadata 9.0.1 [required: >=4.8.3]
     │  │  └─ dependencies of importlib-metadata displayed above
     │  ├─ jupyter_server 2.21.1 [required: >=1.1.2]
     │  │  └─ dependencies of jupyter_server displayed above
     │  └─ python 3.13.15 [required: any]
     ├─ jupyter_core 5.9.1 [required: any]
     │  └─ dependencies of jupyter_core displayed above
     ├─ jupyter_server 2.21.1 [required: >=2.19.0,<3]
     │  └─ dependencies of jupyter_server displayed above
     ├─ jupyterlab_server 2.28.1 [required: >=2.28.0,<3]
     │  ├─ babel 2.18.0 [required: >=2.10]
     │  │  └─ python 3.13.15 [required: any]
     │  ├─ jinja2 3.1.6 [required: >=3.0.3]
     │  │  └─ dependencies of jinja2 displayed above
     │  ├─ json5 0.15.0 [required: >=0.9.0]
     │  │  └─ python 3.13.15 [required: >=3.10]
     │  ├─ jsonschema 4.26.0 [required: >=4.18.0]
     │  │  └─ dependencies of jsonschema displayed above
     │  ├─ jupyter_server 2.21.1 [required: >=1.21,<3]
     │  │  └─ dependencies of jupyter_server displayed above
     │  ├─ packaging 26.3 [required: >=21.3]
     │  │  └─ dependencies of packaging displayed above
     │  ├─ python 3.13.15 [required: any]
     │  └─ requests 2.34.2 [required: >=2.31]
     │     └─ dependencies of requests displayed above
     ├─ notebook-shim 0.2.4 [required: >=0.2]
     │  ├─ jupyter_server 2.21.1 [required: >=1.8,<3]
     │  │  └─ dependencies of jupyter_server displayed above
     │  └─ python 3.13.15 [required: >=3.9]
     ├─ packaging 26.3 [required: >=23.2]
     │  └─ dependencies of packaging displayed above
     ├─ python 3.13.15 [required: >=3.11]
     ├─ tornado 6.5.10 [required: >=6.2.0]
     │  └─ dependencies of tornado displayed above
     ├─ traitlets 5.16.1 [required: any]
     │  └─ dependencies of traitlets displayed above
     └─ typing_extensions 4.16.0 [required: >=4.4.0]
        └─ dependencies of typing_extensions displayed above
nbclassic==1.3.3
  ├─ ipykernel 7.3.0 [required: any]
  │  └─ dependencies of ipykernel displayed above
  ├─ ipython_genutils 0.2.0 [required: any]
  │  └─ python 3.13.15 [required: >=3.9]
  ├─ nest-asyncio 1.6.0 [required: >=1.5]
  │  └─ dependencies of nest-asyncio displayed above
  ├─ notebook-shim 0.2.4 [required: >=0.2.3]
  │  └─ dependencies of notebook-shim displayed above
  └─ python 3.13.15 [required: any]
notebook==7.6.3
  ├─ jupyter_server 2.21.1 [required: >=2.19.0,<3]
  │  └─ dependencies of jupyter_server displayed above
  ├─ jupyter-builder 1.2.3 [required: >=1.0.2,<2]
  │  └─ dependencies of jupyter-builder displayed above
  ├─ jupyterlab 4.6.4 [required: >=4.6.4,<4.7]
  │  └─ dependencies of jupyterlab displayed above
  ├─ jupyterlab_server 2.28.1 [required: >=2.28.0,<3]
  │  └─ dependencies of jupyterlab_server displayed above
  ├─ notebook-shim 0.2.4 [required: >=0.2,<0.3]
  │  └─ dependencies of notebook-shim displayed above
  ├─ python 3.13.15 [required: any]
  └─ tornado 6.5.10 [required: >=6.2.0]
     └─ dependencies of tornado displayed above
```
