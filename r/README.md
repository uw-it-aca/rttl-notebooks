# UWIT JupyterHub for Teaching R notebook
Docker image for UWIT JupyterHub for Teaching R notebook. Installed R version 4.5.3 (2026-03-11)
- Uses Ubuntu linux 24.04 LTS (noble) and Python 3.13.15.
- Detailed information about base R notebook is here: https://jupyter-docker-stacks.readthedocs.io/en/latest/using/selecting.html#jupyter-r-notebook
- General information about working with base images is here: https://jupyter-docker-stacks.readthedocs.io/en/latest/index.html
- Installed packages and versions can be viewed in this image's [Dockerfile](Dockerfile) using `pip list` or `conda list`. Dependency trees for both Pip and Conda packages shown below.
- The JupyterLab interface (v4.6.4) is installed and is set as default
- Jupyter Notebook version 7.6.3 installed (accessible at the `/tree` endpoint of the server)

## Running notebook locally
- `docker run -p 8888:8888 us-west1-docker.pkg.dev/uwit-mci-axdd/rttl-images/jupyter-r-notebook:2.10`
- Console output will include localhost url with access token.

## Accessing server shell locally
- `docker run -it --entrypoint /bin/bash us-west1-docker.pkg.dev/uwit-mci-axdd/rttl-images/jupyter-r-notebook:2.10`

## Installed Python packages

### Pip packages
via `pipdeptree --exclude pipdeptree`

```
astroML==1.0.2.post1
├── astropy [required: >=3.0, installed: 8.0.3]
│   ├── astropy-iers-data [required: >=0.2026.10.19.0.52.1, installed: 0.2026.12.14.0.39.43]
│   ├── numpy [required: >=2.0, installed: 2.5.5]
│   ├── packaging [required: >=25.0, installed: 26.4]
│   ├── pyerfa [required: >=2.0.1.3, installed: 2.0.1.5]
│   │   └── numpy [required: >=1.19.3, installed: 2.5.5]
│   └── PyYAML [required: >=6.0.0, installed: 6.0.3]
├── matplotlib [required: >=3.0, installed: 3.11.2]
│   ├── contourpy [required: >=1.0.1, installed: 1.4.0]
│   │   └── numpy [required: >=2.0, installed: 2.5.5]
│   ├── cycler [required: >=0.10, installed: 0.12.1]
│   ├── fonttools [required: >=4.28.2, installed: 4.69.1]
│   ├── kiwisolver [required: >=1.3.1, installed: 1.5.1]
│   ├── numpy [required: >=1.25, installed: 2.5.5]
│   ├── packaging [required: >=20.0, installed: 26.4]
│   ├── pillow [required: >=9, installed: 13.0.0]
│   ├── pyparsing [required: >=3, installed: 3.3.4]
│   └── python-dateutil [required: >=2.7, installed: 2.9.0.post0]
│       └── six [required: >=1.5, installed: 1.17.0]
├── numpy [required: >=1.13, installed: 2.5.5]
├── scikit-learn [required: >=0.18, installed: 1.10.0]
│   ├── joblib [required: >=1.4.0, installed: 1.6.0]
│   │   └── cloudpickle [required: >=3.0, installed: 3.1.3]
│   ├── narwhals [required: >=2.0.1, installed: 2.31.0]
│   ├── numpy [required: >=1.26.3, installed: 2.5.5]
│   ├── scipy [required: >=1.12.0, installed: 1.18.1]
│   │   └── numpy [required: >=2.0.0,<2.8, installed: 2.5.5]
│   └── threadpoolctl [required: >=3.5.0, installed: 3.8.0]
└── scipy [required: >=0.18, installed: 1.18.1] (*)
astroplan==0.10.1
├── astropy [required: >=4, installed: 8.0.3]
│   ├── astropy-iers-data [required: >=0.2026.10.19.0.52.1, installed: 0.2026.12.14.0.39.43]
│   ├── numpy [required: >=2.0, installed: 2.5.5]
│   ├── packaging [required: >=25.0, installed: 26.4]
│   ├── pyerfa [required: >=2.0.1.3, installed: 2.0.1.5]
│   │   └── numpy [required: >=1.19.3, installed: 2.5.5]
│   └── PyYAML [required: >=6.0.0, installed: 6.0.3]
├── numpy [required: >=1.17, installed: 2.5.5]
├── pytz [required: Any, installed: 2026.6]
└── six [required: Any, installed: 1.17.0]
astroquery==0.4.12
├── astropy [required: >=5.0, installed: 8.0.3]
│   ├── astropy-iers-data [required: >=0.2026.10.19.0.52.1, installed: 0.2026.12.14.0.39.43]
│   ├── numpy [required: >=2.0, installed: 2.5.5]
│   ├── packaging [required: >=25.0, installed: 26.4]
│   ├── pyerfa [required: >=2.0.1.3, installed: 2.0.1.5]
│   │   └── numpy [required: >=1.19.3, installed: 2.5.5]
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
├── numpy [required: >=1.22, installed: 2.5.5]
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
│   ├── matplotlib [required: >=3.9.4,<4, installed: 3.11.2]
│   │   ├── contourpy [required: >=1.0.1, installed: 1.4.0]
│   │   │   └── numpy [required: >=2.0, installed: 2.5.5]
│   │   ├── cycler [required: >=0.10, installed: 0.12.1]
│   │   ├── fonttools [required: >=4.28.2, installed: 4.69.1]
│   │   ├── kiwisolver [required: >=1.3.1, installed: 1.5.1]
│   │   ├── numpy [required: >=1.25, installed: 2.5.5]
│   │   ├── packaging [required: >=20.0, installed: 26.4]
│   │   ├── pillow [required: >=9, installed: 13.0.0]
│   │   ├── pyparsing [required: >=3, installed: 3.3.4]
│   │   └── python-dateutil [required: >=2.7, installed: 2.9.0.post0]
│   │       └── six [required: >=1.5, installed: 1.17.0]
│   ├── networkx [required: >=3.4, installed: 3.7]
│   ├── numpy [required: >=2.0.2,<3, installed: 2.5.5]
│   ├── scipy [required: >=1.13.1,<2, installed: 1.18.1]
│   │   └── numpy [required: >=2.0.0,<2.8, installed: 2.5.5]
│   ├── tabulate [required: >=0.9.0, installed: 0.10.0]
│   └── tomlkit [required: >=0.13.2,<1, installed: 0.15.3]
├── fuzzywuzzy [required: >=0.18.0, installed: 0.18.0]
├── h5netcdf [required: >=1.8.1, installed: 1.9.0]
│   ├── numpy [required: Any, installed: 2.5.5]
│   └── packaging [required: Any, installed: 26.4]
├── h5py [required: >=3.16.0, installed: 3.16.0]
│   └── numpy [required: >=1.21.2, installed: 2.5.5]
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
│   │   │   ├── numpy [required: >=2.0.0, installed: 2.5.5]
│   │   │   └── numpy [required: >=2.1.0, installed: 2.5.5]
│   │   ├── numpy [required: >=2.0, installed: 2.5.5]
│   │   └── scipy [required: >=1.14, installed: 1.18.1] (*)
│   ├── ml_dtypes [required: >=0.5.0, installed: 0.7.0] (*)
│   ├── numpy [required: >=2.2, installed: 2.5.5]
│   ├── opt_einsum [required: Any, installed: 3.4.0]
│   └── scipy [required: >=1.15, installed: 1.18.1] (*)
├── Jinja2 [required: >=3.1.6, installed: 3.1.6]
│   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
├── joblib [required: >=1.5.3, installed: 1.6.0]
│   └── cloudpickle [required: >=3.0, installed: 3.1.3]
├── matplotlib [required: >=3.10.9,<4, installed: 3.11.2] (*)
├── numpy [required: >=2.4.6,<3, installed: 2.5.5]
├── numpyro [required: >=0.21.0, installed: 0.22.0]
│   ├── jax [required: >=0.7.0, installed: 0.12.1] (*)
│   ├── jaxlib [required: >=0.7.0, installed: 0.12.1] (*)
│   ├── multipledispatch [required: Any, installed: 1.0.0]
│   ├── numpy [required: Any, installed: 2.5.5]
│   └── tqdm [required: Any, installed: 4.70.1]
├── pandas [required: >=2.3.3,<3, installed: 2.3.3]
│   ├── numpy [required: >=1.26.0, installed: 2.5.5]
│   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0] (*)
│   ├── pytz [required: >=2020.1, installed: 2026.6]
│   └── tzdata [required: >=2022.7, installed: 2026.4]
├── pymc [required: >=6.0.1, installed: 6.5.0]
│   ├── arviz [required: >=1.1.0,<2.0, installed: 1.3.0]
│   │   ├── arviz-base [required: >=1.3.0,<1.4.0, installed: 1.3.1]
│   │   │   ├── lazy-loader [required: >=0.4, installed: 0.6]
│   │   │   │   └── packaging [required: Any, installed: 26.4]
│   │   │   ├── numpy [required: >=2, installed: 2.5.5]
│   │   │   ├── typing_extensions [required: >=3.10, installed: 4.16.0]
│   │   │   └── xarray [required: >=2024.11.0, installed: 2026.12.0]
│   │   │       ├── numpy [required: >=2.2, installed: 2.5.5]
│   │   │       ├── packaging [required: >=25.0, installed: 26.4]
│   │   │       └── pandas [required: >=2.3, installed: 2.3.3] (*)
│   │   ├── arviz-plots [required: >=1.3.0,<1.4.0, installed: 1.3.2]
│   │   │   ├── arviz-base [required: >=1.3.1,<1.4.0, installed: 1.3.1] (*)
│   │   │   └── arviz-stats [required: >=1.3.3,<1.4.0, installed: 1.3.3]
│   │   │       ├── arviz-base [required: >=1.3.1,<1.4.0, installed: 1.3.1, extra: xarray] (*)
│   │   │       ├── numpy [required: >=2, installed: 2.5.5]
│   │   │       ├── scipy [required: >=1.13, installed: 1.18.1] (*)
│   │   │       ├── xarray [required: >=2024.11.0, installed: 2026.12.0, extra: xarray] (*)
│   │   │       └── xarray-einstats [required: Any, installed: 0.11.0, extra: xarray]
│   │   │           ├── numpy [required: >=2.0, installed: 2.5.5]
│   │   │           ├── scipy [required: >=1.14, installed: 1.18.1] (*)
│   │   │           └── xarray [required: >=2024.7.0, installed: 2026.12.0] (*)
│   │   └── arviz-stats [required: >=1.3.0,<1.4.0, installed: 1.3.3] (*)
│   ├── better_optimize [required: >=0.5.1,<0.6, installed: 0.5.1]
│   │   ├── joblib [required: >=1.4, installed: 1.6.0] (*)
│   │   ├── numpy [required: Any, installed: 2.5.5]
│   │   ├── pandas [required: Any, installed: 2.3.3] (*)
│   │   ├── rich [required: Any, installed: 15.0.0]
│   │   │   ├── markdown-it-py [required: >=2.2.0, installed: 4.3.0]
│   │   │   │   └── mdurl [required: ~=0.1, installed: 0.1.2]
│   │   │   └── Pygments [required: >=2.13.0,<3.0.0, installed: 2.21.0]
│   │   ├── scipy [required: >=1.18, installed: 1.18.1] (*)
│   │   └── threadpoolctl [required: Any, installed: 3.8.0]
│   ├── cachetools [required: >=4.2.1,<8, installed: 7.3.6]
│   ├── cloudpickle [required: Any, installed: 3.1.3]
│   ├── numpy [required: >=1.25.0, installed: 2.5.5]
│   ├── pandas [required: >=0.24.0, installed: 2.3.3] (*)
│   ├── pytensor [required: >=3.4,<3.5, installed: 3.4.1]
│   │   ├── filelock [required: >=3.15, installed: 4.6.1]
│   │   ├── numba [required: >=0.58,<=0.68.1, installed: 0.68.1]
│   │   │   ├── llvmlite [required: >=0.50.0.dev0,<0.51, installed: 0.50.0]
│   │   │   └── numpy [required: >=1.22,<2.6, installed: 2.5.5]
│   │   ├── numpy [required: >=2.0, installed: 2.5.5]
│   │   ├── scipy [required: >=1,<2, installed: 1.18.1] (*)
│   │   └── setuptools [required: >=59.0.0, installed: 84.0.0]
│   ├── rich [required: >=13.7.1, installed: 15.0.0] (*)
│   ├── scipy [required: >=1.4.1, installed: 1.18.1] (*)
│   ├── threadpoolctl [required: >=3.1.0,<4.0.0, installed: 3.8.0]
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
blinker==1.9.0
bokeh==3.10.2
├── Jinja2 [required: >=2.9, installed: 3.1.6]
│   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
├── narwhals [required: >=1.13, installed: 2.31.0]
├── numpy [required: >=1.16, installed: 2.5.5]
├── packaging [required: >=16.8, installed: 26.4]
├── pillow [required: >=7.1.0, installed: 13.0.0]
├── PyYAML [required: >=3.10, installed: 6.0.3]
├── tornado [required: >=6.2, installed: 6.5.10]
└── xyzservices [required: >=2021.9.1, installed: 2026.9.1]
Bottleneck==1.6.1
└── numpy [required: >=2.0.0, installed: 2.5.5]
Brotli==1.2.0
cached-property==2.0.1
ccdproc==2.5.1
├── astropy [required: >=5.0.1, installed: 8.0.3]
│   ├── astropy-iers-data [required: >=0.2026.10.19.0.52.1, installed: 0.2026.12.14.0.39.43]
│   ├── numpy [required: >=2.0, installed: 2.5.5]
│   ├── packaging [required: >=25.0, installed: 26.4]
│   ├── pyerfa [required: >=2.0.1.3, installed: 2.0.1.5]
│   │   └── numpy [required: >=1.19.3, installed: 2.5.5]
│   └── PyYAML [required: >=6.0.0, installed: 6.0.3]
├── astroscrappy [required: >=1.1.0, installed: 1.2.0]
│   ├── astropy [required: Any, installed: 8.0.3] (*)
│   └── numpy [required: Any, installed: 2.5.5]
├── numpy [required: >=1.24, installed: 2.5.5]
├── reproject [required: >=0.7, installed: 0.21.0]
│   ├── astropy [required: >=5.0, installed: 8.0.3] (*)
│   ├── astropy_healpix [required: >=1.0, installed: 2.0.1]
│   │   ├── astropy [required: >=6.1, installed: 8.0.3] (*)
│   │   └── numpy [required: >=2, installed: 2.5.5]
│   ├── dask [required: >=2024.4.1, installed: 2026.11.0]
│   │   ├── click [required: >=8.1, installed: 8.5.1]
│   │   ├── cloudpickle [required: >=3.0.0, installed: 3.1.3]
│   │   ├── fsspec [required: >=2021.9.0, installed: 2026.9.0]
│   │   ├── numpy [required: >=1.24, installed: 2.5.5, extra: array]
│   │   ├── packaging [required: >=20.0, installed: 26.4]
│   │   ├── partd [required: >=1.4.0, installed: 1.4.2]
│   │   │   ├── locket [required: Any, installed: 1.0.0]
│   │   │   └── toolz [required: Any, installed: 1.2.0]
│   │   ├── PyYAML [required: >=5.4.1, installed: 6.0.3]
│   │   └── toolz [required: >=0.12.0, installed: 1.2.0]
│   ├── dask-image [required: >=2025.11.0, installed: 2026.5.0]
│   │   ├── dask [required: >=2024.4.1, installed: 2026.11.0] (*)
│   │   ├── numpy [required: >=1.18, installed: 2.5.5]
│   │   ├── PIMS [required: >=0.4.1, installed: 0.7]
│   │   │   ├── ImageIO [required: Any, installed: 2.38.2]
│   │   │   │   ├── numpy [required: Any, installed: 2.5.5]
│   │   │   │   └── pillow [required: >=8.3.2, installed: 13.0.0]
│   │   │   ├── numpy [required: >=1.19, installed: 2.5.5]
│   │   │   ├── packaging [required: Any, installed: 26.4]
│   │   │   ├── slicerator [required: >=0.9.8, installed: 1.1.0]
│   │   │   └── tifffile [required: Any, installed: 2026.12.12]
│   │   │       └── numpy [required: >=2.1, installed: 2.5.5]
│   │   ├── scipy [required: >=1.7.0, installed: 1.18.1]
│   │   │   └── numpy [required: >=2.0.0,<2.8, installed: 2.5.5]
│   │   └── tifffile [required: >=2020.10.1, installed: 2026.12.12] (*)
│   ├── fsspec [required: >=2021.9, installed: 2026.9.0]
│   ├── numpy [required: >=1.23, installed: 2.5.5]
│   ├── pillow [required: >=10.0, installed: 13.0.0]
│   ├── PyAVM [required: >=0.9.6, installed: 0.9.10]
│   ├── scipy [required: >=1.9, installed: 1.18.1] (*)
│   └── zarr [required: >=2.17.0, installed: 3.4.2]
│       ├── donfig [required: >=0.8, installed: 0.8.1.post1]
│       │   └── PyYAML [required: Any, installed: 6.0.3]
│       ├── google-crc32c [required: >=1.5, installed: 1.9.1]
│       ├── msgspec [required: >=0.19, installed: 0.22.0]
│       ├── numcodecs [required: >=0.16.6,!=0.17.0, installed: 0.17.1]
│       │   ├── numpy [required: >=2.0, installed: 2.5.5]
│       │   └── typing_extensions [required: Any, installed: 4.16.0]
│       ├── numpy [required: >=2, installed: 2.5.5]
│       ├── packaging [required: >=22.0, installed: 26.4]
│       └── typing_extensions [required: >=4.14, installed: 4.16.0]
├── scikit-image [required: Any, installed: 0.26.0]
│   ├── ImageIO [required: >=2.33,!=2.35.0, installed: 2.38.2] (*)
│   ├── lazy-loader [required: >=0.4, installed: 0.6]
│   │   └── packaging [required: Any, installed: 26.4]
│   ├── networkx [required: >=3.0, installed: 3.7]
│   ├── numpy [required: >=1.24, installed: 2.5.5]
│   ├── packaging [required: >=21, installed: 26.4]
│   ├── pillow [required: >=10.1, installed: 13.0.0]
│   ├── scipy [required: >=1.11.4, installed: 1.18.1] (*)
│   └── tifffile [required: >=2022.8.12, installed: 2026.12.12] (*)
└── scipy [required: Any, installed: 1.18.1] (*)
choicemodels==0.3
├── numpy [required: >=1.21, installed: 2.5.5]
├── pandas [required: >=1.5,<4, installed: 2.3.3]
│   ├── numpy [required: >=1.26.0, installed: 2.5.5]
│   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0]
│   │   └── six [required: >=1.5, installed: 1.17.0]
│   ├── pytz [required: >=2020.1, installed: 2026.6]
│   └── tzdata [required: >=2022.7, installed: 2026.4]
├── patsy [required: >=0.5, installed: 1.0.3]
│   ├── numpy [required: >=1.4, installed: 2.5.5]
│   └── packaging [required: Any, installed: 26.4]
├── scipy [required: >=1.7, installed: 1.18.1]
│   └── numpy [required: >=2.0.0,<2.8, installed: 2.5.5]
├── statsmodels [required: >=0.13, installed: 0.15.0]
│   ├── formulaic [required: >=1.1.0, installed: 1.2.2]
│   │   ├── interface_meta [required: >=1.2.0, installed: 1.3.0]
│   │   ├── narwhals [required: >=1.17, installed: 2.31.0]
│   │   ├── numpy [required: >=1.20.0, installed: 2.5.5]
│   │   ├── pandas [required: >=1.3, installed: 2.3.3] (*)
│   │   ├── scipy [required: >=1.6, installed: 1.18.1] (*)
│   │   ├── typing_extensions [required: >=4.2.0, installed: 4.16.0]
│   │   └── wrapt [required: >=1.17.0rc1, installed: 2.5.2]
│   ├── numpy [required: >=1.23.5,<3, installed: 2.5.5]
│   ├── packaging [required: >=21.3, installed: 26.4]
│   ├── pandas [required: >=1.4,!=2.1.0, installed: 2.3.3] (*)
│   ├── patsy [required: >=0.5.6, installed: 1.0.3] (*)
│   └── scipy [required: >=1.8,!=1.9.2, installed: 1.18.1] (*)
└── tqdm [required: >=4.64, installed: 4.70.1]
click-plugins==1.1.1.2
└── click [required: >=4.0, installed: 8.5.1]
cligj==0.7.2
└── click [required: >=4.0, installed: 8.5.1]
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
cytoolz==1.2.0
└── toolz [required: >=0.8.0, installed: 1.2.0]
distributed==2026.11.0
├── click [required: >=8.0, installed: 8.5.1]
├── cloudpickle [required: >=3.0.0, installed: 3.1.3]
├── dask [required: >=2026.11.0,<2026.11.1, installed: 2026.11.0]
│   ├── click [required: >=8.1, installed: 8.5.1]
│   ├── cloudpickle [required: >=3.0.0, installed: 3.1.3]
│   ├── fsspec [required: >=2021.9.0, installed: 2026.9.0]
│   ├── packaging [required: >=20.0, installed: 26.4]
│   ├── partd [required: >=1.4.0, installed: 1.4.2]
│   │   ├── locket [required: Any, installed: 1.0.0]
│   │   └── toolz [required: Any, installed: 1.2.0]
│   ├── PyYAML [required: >=5.4.1, installed: 6.0.3]
│   └── toolz [required: >=0.12.0, installed: 1.2.0]
├── Jinja2 [required: >=2.10.3, installed: 3.1.6]
│   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
├── locket [required: >=1.0.0, installed: 1.0.0]
├── msgpack [required: >=1.0.2, installed: 1.2.2]
├── packaging [required: >=20.0, installed: 26.4]
├── psutil [required: >=5.8.0, installed: 7.2.2]
├── PyYAML [required: >=5.4.1, installed: 6.0.3]
├── sortedcontainers [required: >=2.0.5, installed: 2.4.0]
├── tblib [required: >=1.6.0,!=3.2.0,!=3.2.1, installed: 3.2.2]
├── toolz [required: >=0.12.0, installed: 1.2.0]
├── tornado [required: >=6.2.0, installed: 6.5.10]
└── zict [required: >=3.0.0, installed: 3.0.0]
emcee==3.1.6
└── numpy [required: Any, installed: 2.5.5]
exceptiongroup==1.3.2
flake8==7.5.0
├── mccabe [required: >=0.7.0,<0.8.0, installed: 0.7.0]
├── pycodestyle [required: >=2.15.0,<2.16.0, installed: 2.15.0]
└── pyflakes [required: >=4.1.0,<4.2.0, installed: 4.1.0]
gatspy==0.3
gwcs==1.0.4
├── asdf [required: >=4.0.0, installed: 6.0.0]
│   ├── asdf_standard [required: >=1.1.0, installed: 1.5.0]
│   ├── attrs [required: >=22.2.0, installed: 26.1.0]
│   ├── jmespath [required: >=0.6.2, installed: 1.1.0]
│   ├── numpy [required: >=1.22, installed: 2.5.5]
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
│   │   ├── numpy [required: >=2.0, installed: 2.5.5]
│   │   ├── packaging [required: >=25.0, installed: 26.4]
│   │   ├── pyerfa [required: >=2.0.1.3, installed: 2.0.1.5]
│   │   │   └── numpy [required: >=1.19.3, installed: 2.5.5]
│   │   └── PyYAML [required: >=6.0.0, installed: 6.0.3]
│   ├── numpy [required: >=1.26.4, installed: 2.5.5]
│   └── packaging [required: >=19, installed: 26.4]
├── asdf_wcs_schemas [required: >=0.5.0, installed: 0.5.0]
│   ├── asdf_coordinates_schemas [required: >=0.4.0, installed: 0.5.1] (*)
│   ├── asdf_standard [required: >=1.1.0, installed: 1.5.0]
│   └── asdf_transform_schemas [required: >=0.6.0, installed: 0.6.0] (*)
├── astropy [required: >=7.0, installed: 8.0.3] (*)
├── numpy [required: >=2.0, installed: 2.5.5]
└── scipy [required: >=1.14.1, installed: 1.18.1]
    └── numpy [required: >=2.0.0,<2.8, installed: 2.5.5]
h2==4.4.1
├── hpack [required: >=4.2,<5, installed: 4.2.0]
└── hyperframe [required: >=6.1,<7, installed: 6.1.0]
hickle==5.0.4
├── h5py [required: >=2.10.0, installed: 3.16.0]
│   └── numpy [required: >=1.21.2, installed: 2.5.5]
├── numpy [required: >=1.8,!=1.20, installed: 2.5.5]
└── six [required: Any, installed: 1.17.0]
importlib_metadata==9.0.1
└── zipp [required: >=3.20, installed: 4.1.0]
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
│   │   ├── numpy [required: >=1.10.4, installed: 2.5.5]
│   │   ├── traitlets [required: >=4.3.0, installed: 5.16.1]
│   │   └── traittypes [required: >=0.0.6, installed: 0.2.3]
│   │       └── traitlets [required: >=4.2.2, installed: 5.16.1]
│   ├── ipywidgets [required: >=7.5.0,<9, installed: 8.1.9] (*)
│   ├── numpy [required: >=1.10.4, installed: 2.5.5]
│   ├── pandas [required: >=1.0.0, installed: 2.3.3]
│   │   ├── numpy [required: >=1.26.0, installed: 2.5.5]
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
jplephem==2.24
└── numpy [required: Any, installed: 2.5.5]
jupyter-resource-usage==1.3.2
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
jupyterlab_a11y_checker==0.2.10
libmambapy==2.8.1
lmfit==1.3.4
├── asteval [required: >=1.0, installed: 1.0.10]
├── dill [required: >=0.3.4, installed: 0.4.1]
├── numpy [required: >=1.24, installed: 2.5.5]
├── scipy [required: >=1.10.0, installed: 1.18.1]
│   └── numpy [required: >=2.0.0,<2.8, installed: 2.5.5]
└── uncertainties [required: >=3.2.2, installed: 3.2.3]
lxml==6.2.1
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
openpyxl==3.1.5
└── et_xmlfile [required: Any, installed: 2.0.0]
overrides==7.7.0
photutils==3.1.1
├── astropy [required: >=7.0, installed: 8.0.3]
│   ├── astropy-iers-data [required: >=0.2026.10.19.0.52.1, installed: 0.2026.12.14.0.39.43]
│   ├── numpy [required: >=2.0, installed: 2.5.5]
│   ├── packaging [required: >=25.0, installed: 26.4]
│   ├── pyerfa [required: >=2.0.1.3, installed: 2.0.1.5]
│   │   └── numpy [required: >=1.19.3, installed: 2.5.5]
│   └── PyYAML [required: >=6.0.0, installed: 6.0.3]
├── numpy [required: >=2.0, installed: 2.5.5]
└── scipy [required: >=1.15.0, installed: 1.18.1]
    └── numpy [required: >=2.0.0,<2.8, installed: 2.5.5]
pip==26.2.1
plotnine==0.15.9
├── matplotlib [required: >=3.8.0, installed: 3.11.2]
│   ├── contourpy [required: >=1.0.1, installed: 1.4.0]
│   │   └── numpy [required: >=2.0, installed: 2.5.5]
│   ├── cycler [required: >=0.10, installed: 0.12.1]
│   ├── fonttools [required: >=4.28.2, installed: 4.69.1]
│   ├── kiwisolver [required: >=1.3.1, installed: 1.5.1]
│   ├── numpy [required: >=1.25, installed: 2.5.5]
│   ├── packaging [required: >=20.0, installed: 26.4]
│   ├── pillow [required: >=9, installed: 13.0.0]
│   ├── pyparsing [required: >=3, installed: 3.3.4]
│   └── python-dateutil [required: >=2.7, installed: 2.9.0.post0]
│       └── six [required: >=1.5, installed: 1.17.0]
├── mizani [required: ~=0.14.0, installed: 0.14.6]
│   ├── numpy [required: >=1.23.5, installed: 2.5.5]
│   ├── pandas [required: >=2.2.0, installed: 2.3.3]
│   │   ├── numpy [required: >=1.26.0, installed: 2.5.5]
│   │   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0] (*)
│   │   ├── pytz [required: >=2020.1, installed: 2026.6]
│   │   └── tzdata [required: >=2022.7, installed: 2026.4]
│   └── scipy [required: >=1.8.0, installed: 1.18.1]
│       └── numpy [required: >=2.0.0,<2.8, installed: 2.5.5]
├── numpy [required: >=1.23.5, installed: 2.5.5]
├── pandas [required: >=2.2.0, installed: 2.3.3] (*)
├── scipy [required: >=1.8.0, installed: 1.18.1] (*)
└── statsmodels [required: >=0.14.6, installed: 0.15.0]
    ├── formulaic [required: >=1.1.0, installed: 1.2.2]
    │   ├── interface_meta [required: >=1.2.0, installed: 1.3.0]
    │   ├── narwhals [required: >=1.17, installed: 2.31.0]
    │   ├── numpy [required: >=1.20.0, installed: 2.5.5]
    │   ├── pandas [required: >=1.3, installed: 2.3.3] (*)
    │   ├── scipy [required: >=1.6, installed: 1.18.1] (*)
    │   ├── typing_extensions [required: >=4.2.0, installed: 4.16.0]
    │   └── wrapt [required: >=1.17.0rc1, installed: 2.5.2]
    ├── numpy [required: >=1.23.5,<3, installed: 2.5.5]
    ├── packaging [required: >=21.3, installed: 26.4]
    ├── pandas [required: >=1.4,!=2.1.0, installed: 2.3.3] (*)
    ├── patsy [required: >=0.5.6, installed: 1.0.3]
    │   ├── numpy [required: >=1.4, installed: 2.5.5]
    │   └── packaging [required: Any, installed: 26.4]
    └── scipy [required: >=1.8,!=1.9.2, installed: 1.18.1] (*)
pqdm==0.2.0
├── bounded-pool-executor [required: Any, installed: 0.0.3]
├── tqdm [required: Any, installed: 4.70.1]
└── typing_extensions [required: Any, installed: 4.16.0]
pyarrow==25.0.0
PyJWT==2.15.0
pylogit==1.0.1
├── future [required: >=0.16, installed: 1.0.0]
├── numpy [required: >=1.10.2, installed: 2.5.5]
├── pandas [required: >=0.16.2, installed: 2.3.3]
│   ├── numpy [required: >=1.26.0, installed: 2.5.5]
│   ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0]
│   │   └── six [required: >=1.5, installed: 1.17.0]
│   ├── pytz [required: >=2020.1, installed: 2026.6]
│   └── tzdata [required: >=2022.7, installed: 2026.4]
├── scipy [required: >=0.16.1, installed: 1.18.1]
│   └── numpy [required: >=2.0.0,<2.8, installed: 2.5.5]
├── statsmodels [required: >=0.6.1, installed: 0.15.0]
│   ├── formulaic [required: >=1.1.0, installed: 1.2.2]
│   │   ├── interface_meta [required: >=1.2.0, installed: 1.3.0]
│   │   ├── narwhals [required: >=1.17, installed: 2.31.0]
│   │   ├── numpy [required: >=1.20.0, installed: 2.5.5]
│   │   ├── pandas [required: >=1.3, installed: 2.3.3] (*)
│   │   ├── scipy [required: >=1.6, installed: 1.18.1] (*)
│   │   ├── typing_extensions [required: >=4.2.0, installed: 4.16.0]
│   │   └── wrapt [required: >=1.17.0rc1, installed: 2.5.2]
│   ├── numpy [required: >=1.23.5,<3, installed: 2.5.5]
│   ├── packaging [required: >=21.3, installed: 26.4]
│   ├── pandas [required: >=1.4,!=2.1.0, installed: 2.3.3] (*)
│   ├── patsy [required: >=0.5.6, installed: 1.0.3]
│   │   ├── numpy [required: >=1.4, installed: 2.5.5]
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
    ├── numpy [required: >=1.26.0, installed: 2.5.5]
    ├── python-dateutil [required: >=2.8.2, installed: 2.9.0.post0] (*)
    ├── pytz [required: >=2020.1, installed: 2026.6]
    └── tzdata [required: >=2022.7, installed: 2026.4]
rasterio==1.5.2
├── affine [required: Any, installed: 3.0.1]
│   └── attrs [required: >=21.3.0, installed: 26.1.0]
├── attrs [required: Any, installed: 26.1.0]
├── certifi [required: Any, installed: 2026.7.22]
├── click [required: >=4.0,!=8.2.*, installed: 8.5.1]
├── numpy [required: >=2, installed: 2.5.5]
└── pyparsing [required: >=3.0, installed: 3.3.4]
regions==0.13
├── astropy [required: >=7.0, installed: 8.0.3]
│   ├── astropy-iers-data [required: >=0.2026.10.19.0.52.1, installed: 0.2026.12.14.0.39.43]
│   ├── numpy [required: >=2.0, installed: 2.5.5]
│   ├── packaging [required: >=25.0, installed: 26.4]
│   ├── pyerfa [required: >=2.0.1.3, installed: 2.0.1.5]
│   │   └── numpy [required: >=1.19.3, installed: 2.5.5]
│   └── PyYAML [required: >=6.0.0, installed: 6.0.3]
└── numpy [required: >=2.0, installed: 2.5.5]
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
│   └── wrapt [required: >=1.10.10,<3.0.0, installed: 2.5.2]
├── aiohttp [required: >=3.9.0,!=4.0.0a0,!=4.0.0a1, installed: 3.14.3] (*)
└── fsspec [required: >=2026.9.0,<2026.9.1, installed: 2026.9.0]
seaborn==0.13.2
├── matplotlib [required: >=3.4,!=3.6.1, installed: 3.11.2]
│   ├── contourpy [required: >=1.0.1, installed: 1.4.0]
│   │   └── numpy [required: >=2.0, installed: 2.5.5]
│   ├── cycler [required: >=0.10, installed: 0.12.1]
│   ├── fonttools [required: >=4.28.2, installed: 4.69.1]
│   ├── kiwisolver [required: >=1.3.1, installed: 1.5.1]
│   ├── numpy [required: >=1.25, installed: 2.5.5]
│   ├── packaging [required: >=20.0, installed: 26.4]
│   ├── pillow [required: >=9, installed: 13.0.0]
│   ├── pyparsing [required: >=3, installed: 3.3.4]
│   └── python-dateutil [required: >=2.7, installed: 2.9.0.post0]
│       └── six [required: >=1.5, installed: 1.17.0]
├── numpy [required: >=1.20,!=1.24.0, installed: 2.5.5]
└── pandas [required: >=1.2, installed: 2.3.3]
    ├── numpy [required: >=1.26.0, installed: 2.5.5]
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
└── numpy [required: >=1.26, installed: 2.5.5]
snuggs==1.4.7
├── numpy [required: Any, installed: 2.5.5]
└── pyparsing [required: >=2.1.6, installed: 3.3.4]
spacy==3.8.21
├── catalogue [required: >=2.0.6,<2.1.0, installed: 2.0.10]
├── click [required: >=8.2.1,<9.0.0, installed: 8.5.1]
├── confection [required: >=1.3.4,<2.0.0, installed: 1.3.4]
├── cymem [required: >=2.0.2,<2.1.0, installed: 2.0.16]
├── Jinja2 [required: Any, installed: 3.1.6]
│   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
├── murmurhash [required: >=0.28.0,<1.1.0, installed: 1.0.16]
├── numpy [required: >=1.19.0, installed: 2.5.5]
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
│   ├── cloudpickle [required: >=2.2.0, installed: 3.1.3]
│   ├── msgpack [required: >=1.1, installed: 1.2.2]
│   ├── ruamel.yaml [required: >=0.18.16, installed: 0.19.1]
│   └── ujson [required: >=1.35, installed: 6.1.0]
├── thinc [required: >=8.3.12,!=9.*,<10.1.0, installed: 10.0.0]
│   ├── blis [required: >=1.3.0,<1.4.0, installed: 1.3.3]
│   │   └── numpy [required: >=1.19.0,<3.0.0, installed: 2.5.5]
│   ├── catalogue [required: >=2.0.4,<2.1.0, installed: 2.0.10]
│   ├── confection [required: >=1.3.2,<2.0.0, installed: 1.3.4]
│   ├── cymem [required: >=2.0.2,<2.1.0, installed: 2.0.16]
│   ├── murmurhash [required: >=1.0.2,<1.1.0, installed: 1.0.16]
│   ├── numpy [required: >=1.21.0,<3.0.0, installed: 2.5.5]
│   ├── packaging [required: >=20.0, installed: 26.4]
│   ├── preshed [required: >=3.0.2,<3.1.0, installed: 3.0.16] (*)
│   ├── pydantic [required: >=2.0.0,<3.0.0, installed: 2.13.5] (*)
│   ├── setuptools [required: Any, installed: 84.0.0]
│   ├── srsly [required: >=2.4.0,<3.1.0, installed: 2.5.5] (*)
│   └── wasabi [required: >=0.8.1,<1.2.0, installed: 1.1.3]
├── tqdm [required: >=4.38.0,<5.0.0, installed: 4.70.1]
├── typer [required: >=0.3.0,<1.0.0, installed: 0.29.4]
│   ├── annotated-doc [required: >=0.0.2, installed: 0.0.7]
│   ├── pydantic [required: >=2.5.3, installed: 2.13.5] (*)
│   ├── rich [required: >=13.8.0, installed: 15.0.0]
│   │   ├── markdown-it-py [required: >=2.2.0, installed: 4.3.0]
│   │   │   └── mdurl [required: ~=0.1, installed: 0.1.2]
│   │   └── Pygments [required: >=2.13.0,<3.0.0, installed: 2.21.0]
│   └── shellingham [required: >=1.3.0, installed: 1.5.4]
├── wasabi [required: >=0.9.1,<1.2.0, installed: 1.1.3]
└── weasel [required: >=1.0.1,<2.0.0, installed: 1.1.0]
    ├── click [required: >=8.0.0,<9.0.0, installed: 8.5.1]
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
    ├── smart_open [required: >=5.2.1, installed: 10.0.5]
    │   ├── requests [required: Any, installed: 2.34.2, extra: http] (*)
    │   └── wrapt [required: Any, installed: 2.5.2]
    ├── srsly [required: >=2.4.3, installed: 2.5.5] (*)
    ├── typer [required: >=0.3.0, installed: 0.29.4] (*)
    └── wasabi [required: >=0.9.1, installed: 1.1.3]
tables==3.11.1
├── numexpr [required: >=2.6.2, installed: 2.14.2]
│   └── numpy [required: >=1.26.0, installed: 2.5.5]
├── numpy [required: >=1.20.0, installed: 2.5.5]
├── packaging [required: Any, installed: 26.4]
└── py-cpuinfo [required: Any, installed: 9.0.0]
textblob==0.20.1
└── nltk [required: >=3.9, installed: 3.10.4]
    ├── click [required: Any, installed: 8.5.1]
    ├── defusedxml [required: Any, installed: 0.7.1]
    ├── joblib [required: Any, installed: 1.6.0]
    │   └── cloudpickle [required: >=3.0, installed: 3.1.3]
    ├── regex [required: >=2021.8.3, installed: 2026.12.10]
    └── tqdm [required: Any, installed: 4.70.1]
torchaudio==2.11.1+cpu
└── torch [required: >=2.11, installed: 2.16.0+cpu]
    ├── filelock [required: Any, installed: 4.6.1]
    ├── fsspec [required: >=0.8.5, installed: 2026.9.0]
    ├── Jinja2 [required: Any, installed: 3.1.6]
    │   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
    ├── networkx [required: >=2.5.1, installed: 3.7]
    ├── setuptools [required: >=77.0.3, installed: 84.0.0]
    ├── sympy [required: >=1.13.3, installed: 1.14.0]
    │   └── mpmath [required: >=1.1.0,<1.4, installed: 1.3.0]
    └── typing_extensions [required: >=4.15.0, installed: 4.16.0]
torchvision==0.29.2+cpu
├── numpy [required: Any, installed: 2.5.5]
├── pillow [required: >=5.3.0,!=8.3.*, installed: 13.0.0]
└── torch [required: >=2.14.0, installed: 2.16.0+cpu]
    ├── filelock [required: Any, installed: 4.6.1]
    ├── fsspec [required: >=0.8.5, installed: 2026.9.0]
    ├── Jinja2 [required: Any, installed: 3.1.6]
    │   └── MarkupSafe [required: >=2.0, installed: 3.0.3]
    ├── networkx [required: >=2.5.1, installed: 3.7]
    ├── setuptools [required: >=77.0.3, installed: 84.0.0]
    ├── sympy [required: >=1.13.3, installed: 1.14.0]
    │   └── mpmath [required: >=1.1.0,<1.4, installed: 1.3.0]
    └── typing_extensions [required: >=4.15.0, installed: 4.16.0]
typer-slim==0.24.0
└── typer [required: >=0.24.0, installed: 0.29.4]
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
mamba==2.8.1
  ├─ libmamba 2.8.1 [required: >=2.8.1,<2.9.0a0]
  │  ├─ cpp-expected 1.3.1 [required: >=1.3.1,<1.3.2.0a0]
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libgcc 16.2.0 [required: 16.2.0, ha9f2e26_7]
  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     └─ _openmp_mutex 4.5 [required: >=4.5]
  │  │  │        ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │        └─ libgomp 16.2.0 [required: >=7.5.0]
  │  │  │           └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ nlohmann_json-abi 3.12.0 [required: 3.12.0]
  │  ├─ libmsgpack-c 6.1.0 [required: >=6.1.0,<7.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │     └─ dependencies of libgcc displayed above
  │  ├─ simdjson 4.6.11 [required: >=4.6.4,<4.7.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │     └─ dependencies of libgcc displayed above
  │  ├─ reproc 14.2.8.post0 [required: >=14.2,<15.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │     └─ dependencies of libgcc displayed above
  │  ├─ libarchive 3.8.9 [required: >=3.8.7,<3.9.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ bzip2 1.0.8 [required: >=1.0.8,<2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │     └─ dependencies of libgcc displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ liblzma 5.8.3 [required: >=5.8.3,<6.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │     └─ dependencies of libgcc displayed above
  │  │  ├─ libxml2 2.15.4 [required: any]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ icu 78.3 [required: >=78.3,<79.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  ├─ liblzma 5.8.3 [required: >=5.8.3,<6.0a0]
  │  │  │  │  └─ dependencies of liblzma displayed above
  │  │  │  ├─ libxml2-16 2.15.4 [required: 2.15.4, hf3af7cc_0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ icu 78.3 [required: >=78.3,<79.0a0]
  │  │  │  │  │  └─ dependencies of icu displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  │  │  │  └─ dependencies of libiconv displayed above
  │  │  │  │  ├─ liblzma 5.8.3 [required: >=5.8.3,<6.0a0]
  │  │  │  │  │  └─ dependencies of liblzma displayed above
  │  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │     └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │     └─ dependencies of libzlib displayed above
  │  │  ├─ libxml2-16 2.15.4 [required: >=2.15.3]
  │  │  │  └─ dependencies of libxml2-16 displayed above
  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  └─ dependencies of libzlib displayed above
  │  │  ├─ lz4-c 1.10.0 [required: >=1.10.0,<1.11.0a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ lzo 2.10 [required: >=2.10,<3.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │     └─ dependencies of libgcc displayed above
  │  │  ├─ openssl 3.6.4 [required: >=3.5.7,<4.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ ca-certificates 2026.7.22 [required: any]
  │  │  │  │  └─ __unix [required: any]
  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │     └─ dependencies of libgcc displayed above
  │  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │        └─ dependencies of libzlib displayed above
  │  ├─ openssl 3.6.4 [required: >=3.5.6,<4.0a0]
  │  │  └─ dependencies of openssl displayed above
  │  ├─ reproc-cpp 14.2.8.post0 [required: >=14.2,<15.0a0]
  │  │  ├─ reproc 14.2.8.post0 [required: >=14.2.8.post0,<14.3.0a0]
  │  │  │  └─ dependencies of reproc displayed above
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libstdcxx displayed above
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
  │  ├─ fmt 12.1.0 [required: >=12.1.0,<12.2.0a0]
  │  │  └─ dependencies of fmt displayed above
  │  ├─ libcurl 8.22.0 [required: >=8.20.0,<9.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ krb5 1.22.2 [required: >=1.22.2,<1.23.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ keyutils 1.6.3 [required: >=1.6.3,<2.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  ├─ libedit 3.1.20250104 [required: >=3.1.20250104,<4.0a0]
  │  │  │  │  ├─ ncurses 6.6 [required: >=6.6,<7.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  └─ openssl 3.6.4 [required: >=3.5.7,<4.0a0]
  │  │  │     └─ dependencies of openssl displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libnghttp2 1.68.1 [required: >=1.68.1,<2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ c-ares 1.34.8 [required: >=1.34.8,<2.0a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libev 4.33 [required: >=4.33,<5.0a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  └─ openssl 3.6.4 [required: >=3.5.7,<4.0a0]
  │  │  │     └─ dependencies of openssl displayed above
  │  │  ├─ libpsl 0.23.1 [required: >=0.23.1,<0.24.0a0]
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ icu 78.3 [required: >=78.3,<79.0a0]
  │  │  │     └─ dependencies of icu displayed above
  │  │  ├─ libssh2 1.11.1 [required: >=1.11.1,<2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  └─ openssl 3.6.4 [required: >=3.5.7,<4.0a0]
  │  │  │     └─ dependencies of openssl displayed above
  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  └─ dependencies of libzlib displayed above
  │  │  ├─ openssl 3.6.4 [required: >=3.5.8,<4.0a0]
  │  │  │  └─ dependencies of openssl displayed above
  │  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │     └─ dependencies of zstd displayed above
  │  ├─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  └─ dependencies of zstd displayed above
  │  ├─ libsolv 0.7.40 [required: >=0.7.39,<0.8.0a0]
  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │     └─ dependencies of libzlib displayed above
  │  └─ yaml-cpp 0.8.0 [required: >=0.8.0,<0.9.0a0]
  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     ├─ libgcc 16.2.0 [required: >=14]
  │     │  └─ dependencies of libgcc displayed above
  │     └─ libstdcxx 16.2.0 [required: >=14]
  │        └─ dependencies of libstdcxx displayed above
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ reproc-cpp 14.2.8.post0 [required: >=14.2,<15.0a0]
  │  └─ dependencies of reproc-cpp displayed above
  ├─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  └─ dependencies of zstd displayed above
  └─ reproc 14.2.8.post0 [required: >=14.2,<15.0a0]
     └─ dependencies of reproc displayed above
astroml==1.0.2.post1
  ├─ astropy-base 8.0.3 [required: >3]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ astropy-iers-data 0.2026.12.14.0.39.43 [required: >=0.2026.10.19.0.52.1]
  │  │  └─ python 3.13.15 [required: >=3.11]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ numpy 2.5.5 [required: >=2.0]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  └─ libopenblas 0.3.34 [required: >=0.3.34,<1.0a0]
  │  │  │     ├─ libgfortran5 16.2.0 [required: >=15.3.0]
  │  │  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     │  └─ libgcc 16.2.0 [required: >=16.2.0]
  │  │  │     │     └─ dependencies of libgcc displayed above
  │  │  │     ├─ libgfortran 16.2.0 [required: any]
  │  │  │     │  └─ libgfortran5 16.2.0 [required: 16.2.0, h6b99dfc_7]
  │  │  │     │     └─ dependencies of libgfortran5 displayed above
  │  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │     └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ liblapack 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  └─ libblas 3.11.0 [required: 3.11.0, 11_h4a7cf45_openblas]
  │  │  │     └─ dependencies of libblas displayed above
  │  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  └─ libcblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │     └─ libblas 3.11.0 [required: 3.11.0, 11_h4a7cf45_openblas]
  │  │        └─ dependencies of libblas displayed above
  │  ├─ packaging 26.3 [required: >=25.0]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ pyerfa 2.0.1.5 [required: >=2.0.1.3]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ numpy 2.5.5 [required: >=1.23,<3]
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
  ├─ matplotlib-base 3.11.2 [required: >=3]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ contourpy 1.4.0 [required: >=1.0.1]
  │  │  ├─ numpy 2.5.5 [required: >=2.0]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ cycler 0.12.1 [required: >=0.10]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ fonttools 4.69.1 [required: >=4.28.2]
  │  │  ├─ python 3.13.15 [required: any]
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
  │  │  ├─ munkres 1.1.4 [required: any]
  │  │  │  └─ python 3.13.15 [required: >=3.9]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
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
  │  │  │     │     └─ dependencies of libzlib displayed above
  │  │  │     └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │        └─ dependencies of libzlib displayed above
  │  │  └─ libfreetype6 2.14.3 [required: 2.14.3, h5e6c136_2]
  │  │     └─ dependencies of libfreetype6 displayed above
  │  ├─ kiwisolver 1.5.1 [required: >=1.3.1]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ libfreetype 2.14.3 [required: >=2.14.3]
  │  │  └─ dependencies of libfreetype displayed above
  │  ├─ libfreetype6 2.14.3 [required: >=2.14.3]
  │  │  └─ dependencies of libfreetype6 displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libraqm 0.11.0 [required: >=0.11.0,<0.12.0a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ __glibc [required: >=2.28,<3.0.a0]
  │  │  ├─ fribidi 1.0.17 [required: >=1.0.16,<2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │     └─ dependencies of libgcc displayed above
  │  │  ├─ libfreetype 2.14.3 [required: >=2.14.3]
  │  │  │  └─ dependencies of libfreetype displayed above
  │  │  ├─ libfreetype6 2.14.3 [required: >=2.14.3]
  │  │  │  └─ dependencies of libfreetype6 displayed above
  │  │  └─ libharfbuzz 14.5.0 [required: >=14.2.1]
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     ├─ cairo 1.18.6 [required: >=1.18.6,<2.0a0]
  │  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  ├─ fontconfig 2.18.3 [required: >=2.18.3,<3.0a0]
  │  │     │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  │  ├─ libexpat 2.8.5 [required: >=2.8.1,<3.0a0]
  │  │     │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │     │  │  │     └─ dependencies of libgcc displayed above
  │  │     │  │  ├─ libfreetype 2.14.3 [required: >=2.14.3]
  │  │     │  │  │  └─ dependencies of libfreetype displayed above
  │  │     │  │  ├─ libfreetype6 2.14.3 [required: >=2.14.3]
  │  │     │  │  │  └─ dependencies of libfreetype6 displayed above
  │  │     │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │     │  │  │  └─ dependencies of libgcc displayed above
  │  │     │  │  ├─ libuuid 2.42.4 [required: >=2.42.2,<3.0a0]
  │  │     │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │     │  │  │  │  └─ dependencies of libgcc displayed above
  │  │     │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │     │  │     └─ dependencies of libzlib displayed above
  │  │     │  ├─ fonts-conda-ecosystem 1 [required: any]
  │  │     │  │  └─ fonts-conda-forge 1 [required: any]
  │  │     │  │     ├─ font-ttf-ubuntu 0.83 [required: any]
  │  │     │  │     ├─ font-ttf-inconsolata 3.000 [required: any]
  │  │     │  │     ├─ font-ttf-dejavu-sans-mono 2.37 [required: any]
  │  │     │  │     └─ font-ttf-source-code-pro 2.038 [required: any]
  │  │     │  ├─ icu 78.3 [required: >=78.3,<79.0a0]
  │  │     │  │  └─ dependencies of icu displayed above
  │  │     │  ├─ libexpat 2.8.5 [required: >=2.8.1,<3.0a0]
  │  │     │  │  └─ dependencies of libexpat displayed above
  │  │     │  ├─ libfreetype 2.14.3 [required: >=2.14.3]
  │  │     │  │  └─ dependencies of libfreetype displayed above
  │  │     │  ├─ libfreetype6 2.14.3 [required: >=2.14.3]
  │  │     │  │  └─ dependencies of libfreetype6 displayed above
  │  │     │  ├─ libgcc 16.2.0 [required: >=15]
  │  │     │  │  └─ dependencies of libgcc displayed above
  │  │     │  ├─ libglib 2.90.0 [required: >=2.90.0,<3.0a0]
  │  │     │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │     │  │  │  └─ dependencies of libgcc displayed above
  │  │     │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │     │  │  │  └─ dependencies of libiconv displayed above
  │  │     │  │  ├─ pcre2 10.47 [required: >=10.47,<10.48.0a0]
  │  │     │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  │  │  ├─ bzip2 1.0.8 [required: >=1.0.8,<2.0a0]
  │  │     │  │  │  │  └─ dependencies of bzip2 displayed above
  │  │     │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │     │  │  │  │  └─ dependencies of libgcc displayed above
  │  │     │  │  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │     │  │  │     └─ dependencies of libzlib displayed above
  │  │     │  │  ├─ libffi 3.7.0 [required: >=3.7.0,<3.8.0a0]
  │  │     │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │     │  │  │     └─ dependencies of libgcc displayed above
  │  │     │  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │     │  │     └─ dependencies of libzlib displayed above
  │  │     │  ├─ libpng 1.6.58 [required: >=1.6.58,<1.7.0a0]
  │  │     │  │  └─ dependencies of libpng displayed above
  │  │     │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │     │  │  └─ dependencies of libstdcxx displayed above
  │  │     │  ├─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │     │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │     │  │  │  └─ dependencies of libgcc displayed above
  │  │     │  │  ├─ pthread-stubs 0.4 [required: any]
  │  │     │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │     │  │  │     └─ dependencies of libgcc displayed above
  │  │     │  │  ├─ xorg-libxau 1.0.12 [required: >=1.0.12,<2.0a0]
  │  │     │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │     │  │  │     └─ dependencies of libgcc displayed above
  │  │     │  │  └─ xorg-libxdmcp 1.1.5 [required: >=1.1.5,<2.0a0]
  │  │     │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  │     └─ libgcc 16.2.0 [required: >=15]
  │  │     │  │        └─ dependencies of libgcc displayed above
  │  │     │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │     │  │  └─ dependencies of libzlib displayed above
  │  │     │  ├─ pixman 0.46.4 [required: >=0.46.4,<1.0a0]
  │  │     │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │     │  │  │  └─ dependencies of libstdcxx displayed above
  │  │     │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │     │  │  │  └─ dependencies of libgcc displayed above
  │  │     │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  ├─ xorg-libice 1.1.2 [required: >=1.1.2,<2.0a0]
  │  │     │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │     │  │  │  └─ dependencies of libgcc displayed above
  │  │     │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  ├─ xorg-libsm 1.2.6 [required: >=1.2.6,<2.0a0]
  │  │     │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │     │  │  │  └─ dependencies of libgcc displayed above
  │  │     │  │  ├─ xorg-libice 1.1.2 [required: >=1.1.2,<2.0a0]
  │  │     │  │  │  └─ dependencies of xorg-libice displayed above
  │  │     │  │  └─ libuuid 2.42.4 [required: >=2.42.2,<3.0a0]
  │  │     │  │     └─ dependencies of libuuid displayed above
  │  │     │  ├─ xorg-libx11 1.8.13 [required: >=1.8.13,<2.0a0]
  │  │     │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │     │  │  │  └─ dependencies of libgcc displayed above
  │  │     │  │  └─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │     │  │     └─ dependencies of libxcb displayed above
  │  │     │  ├─ xorg-libxext 1.3.7 [required: >=1.3.7,<2.0a0]
  │  │     │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │     │  │  │  └─ dependencies of libgcc displayed above
  │  │     │  │  └─ xorg-libx11 1.8.13 [required: >=1.8.13,<2.0a0]
  │  │     │  │     └─ dependencies of xorg-libx11 displayed above
  │  │     │  └─ xorg-libxrender 0.9.12 [required: >=0.9.12,<0.10.0a0]
  │  │     │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │     ├─ libgcc 16.2.0 [required: >=14]
  │  │     │     │  └─ dependencies of libgcc displayed above
  │  │     │     └─ xorg-libx11 1.8.13 [required: >=1.8.13,<2.0a0]
  │  │     │        └─ dependencies of xorg-libx11 displayed above
  │  │     ├─ graphite2 1.3.15 [required: >=1.3.15,<2.0a0]
  │  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │     │  │  └─ dependencies of libstdcxx displayed above
  │  │     │  └─ libgcc 16.2.0 [required: >=14]
  │  │     │     └─ dependencies of libgcc displayed above
  │  │     ├─ icu 78.3 [required: >=78.3,<79.0a0]
  │  │     │  └─ dependencies of icu displayed above
  │  │     ├─ libfreetype 2.14.3 [required: >=2.14.3]
  │  │     │  └─ dependencies of libfreetype displayed above
  │  │     ├─ libfreetype6 2.14.3 [required: >=2.14.3]
  │  │     │  └─ dependencies of libfreetype6 displayed above
  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │     │  └─ dependencies of libgcc displayed above
  │  │     ├─ libglib 2.90.0 [required: >=2.90.0,<3.0a0]
  │  │     │  └─ dependencies of libglib displayed above
  │  │     ├─ libpng 1.6.58 [required: >=1.6.58,<1.7.0a0]
  │  │     │  └─ dependencies of libpng displayed above
  │  │     ├─ libstdcxx 16.2.0 [required: >=15]
  │  │     │  └─ dependencies of libstdcxx displayed above
  │  │     └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │        └─ dependencies of libzlib displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ numpy 2.5.5 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ packaging 26.3 [required: >=20.0]
  │  │  └─ dependencies of packaging displayed above
  │  ├─ pillow 13.0.0 [required: >=9]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libxcb 1.17.0 [required: >=1.17.0,<2.0a0]
  │  │  │  └─ dependencies of libxcb displayed above
  │  │  ├─ libfreetype 2.14.3 [required: >=2.14.3]
  │  │  │  └─ dependencies of libfreetype displayed above
  │  │  ├─ libfreetype6 2.14.3 [required: >=2.14.3]
  │  │  │  └─ dependencies of libfreetype6 displayed above
  │  │  ├─ lcms2 2.19.1 [required: >=2.19.1,<3.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libjpeg-turbo 3.2.0 [required: >=3.2.0,<4.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  └─ libtiff 4.7.2 [required: >=4.7.2,<4.8.0a0]
  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     ├─ lerc 4.2.0 [required: >=4.2.0,<5.0a0]
  │  │  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │     │  │  └─ dependencies of libgcc displayed above
  │  │  │     │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │  │     │     └─ dependencies of libstdcxx displayed above
  │  │  │     ├─ libdeflate 1.25 [required: >=1.25,<1.26.0a0]
  │  │  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │     │     └─ dependencies of libgcc displayed above
  │  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │     ├─ libjpeg-turbo 3.2.0 [required: >=3.2.0,<4.0a0]
  │  │  │     │  └─ dependencies of libjpeg-turbo displayed above
  │  │  │     ├─ liblzma 5.8.3 [required: >=5.8.3,<6.0a0]
  │  │  │     │  └─ dependencies of liblzma displayed above
  │  │  │     ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │     │  └─ dependencies of libstdcxx displayed above
  │  │  │     ├─ libwebp-base 1.6.0 [required: >=1.6.0,<2.0a0]
  │  │  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     │  └─ libgcc 16.2.0 [required: >=14]
  │  │  │     │     └─ dependencies of libgcc displayed above
  │  │  │     ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │     │  └─ dependencies of libzlib displayed above
  │  │  │     └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │        └─ dependencies of zstd displayed above
  │  │  ├─ libwebp-base 1.6.0 [required: >=1.6.0,<2.0a0]
  │  │  │  └─ dependencies of libwebp-base displayed above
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
  │  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  ├─ zlib-ng 2.3.3 [required: >=2.3.3,<2.4.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  ├─ tk 8.6.13 [required: >=8.6.13,<8.7.0a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │     └─ dependencies of libzlib displayed above
  │  │  ├─ libtiff 4.7.2 [required: >=4.7.2,<4.8.0a0]
  │  │  │  └─ dependencies of libtiff displayed above
  │  │  └─ libjpeg-turbo 3.2.0 [required: >=3.2.0,<4.0a0]
  │  │     └─ dependencies of libjpeg-turbo displayed above
  │  ├─ pyparsing 3.3.4 [required: >=3]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  ├─ python-dateutil 2.9.0.post0 [required: >=2.7]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ six 1.17.0 [required: >=1.5]
  │  │     └─ python 3.13.15 [required: any]
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ qhull 2020.2 [required: >=2020.2,<2020.3.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │     └─ dependencies of libstdcxx displayed above
  │  └─ tk 8.6.13 [required: >=8.6.13,<8.7.0a0]
  │     └─ dependencies of tk displayed above
  ├─ numpy 2.5.5 [required: >=1.13]
  │  └─ dependencies of numpy displayed above
  ├─ python 3.13.15 [required: >=3.9]
  ├─ scikit-learn 1.10.0 [required: >=0.18]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ numpy 2.5.5 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ scipy 1.18.1 [required: >=1.12.0]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ numpy 2.5.5 [required: >=1.25,<3]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libgfortran5 16.2.0 [required: >=15.3.0]
  │  │  │  └─ dependencies of libgfortran5 displayed above
  │  │  ├─ libgfortran 16.2.0 [required: any]
  │  │  │  └─ dependencies of libgfortran displayed above
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ liblapack 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  └─ dependencies of liblapack displayed above
  │  │  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  └─ dependencies of libblas displayed above
  │  │  ├─ libcblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  └─ dependencies of libcblas displayed above
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ joblib 1.6.0 [required: >=1.4.0]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ cloudpickle 3.1.3 [required: >=3.0]
  │  │     └─ python 3.13.15 [required: any]
  │  ├─ threadpoolctl 3.8.0 [required: >=3.5.0]
  │  │  └─ python 3.13.15 [required: >=3.11]
  │  ├─ narwhals 2.31.0 [required: >=2.0.1]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ _openmp_mutex 4.5 [required: >=4.5]
  │  │  └─ dependencies of _openmp_mutex displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  └─ scipy 1.18.1 [required: >=0.18]
     └─ dependencies of scipy displayed above
astroplan==0.10.1
  ├─ astropy-base 8.0.3 [required: >=4]
  │  └─ dependencies of astropy-base displayed above
  ├─ matplotlib-base 3.11.2 [required: any]
  │  └─ dependencies of matplotlib-base displayed above
  ├─ numpy 2.5.5 [required: >=1.17]
  │  └─ dependencies of numpy displayed above
  ├─ python 3.13.15 [required: >=3.9]
  ├─ pytz 2026.6 [required: any]
  │  └─ python 3.13.15 [required: any]
  └─ six 1.17.0 [required: any]
     └─ dependencies of six displayed above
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
  │  │     └─ python 3.13.15 [required: any]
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
  │     │  └─ python 3.13.15 [required: any]
  │     ├─ libgcc 16.2.0 [required: >=14]
  │     │  └─ dependencies of libgcc displayed above
  │     ├─ multidict 6.7.1 [required: >=4.0]
  │     │  └─ dependencies of multidict displayed above
  │     ├─ propcache 0.5.2 [required: >=0.2.1]
  │     │  └─ dependencies of propcache displayed above
  │     ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │     └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ astropy-base 8.0.3 [required: >=8.0.3,<8.0.4.0a0]
  │  └─ dependencies of astropy-base displayed above
  ├─ beautifulsoup4 4.15.0 [required: >=4.11.2]
  │  ├─ python 3.13.15 [required: >=3.10]
  │  ├─ soupsieve 2.10 [required: >=1.2]
  │  │  └─ python 3.13.15 [required: >=3.11]
  │  └─ typing-extensions 4.16.0 [required: any]
  │     └─ typing_extensions 4.16.0 [required: ==4.16.0, pyhcf101f3_0]
  │        └─ dependencies of typing_extensions displayed above
  ├─ bleach 6.4.0 [required: >=3.2.1]
  │  ├─ python 3.13.15 [required: any]
  │  └─ webencodings 0.5.1 [required: any]
  │     └─ python 3.13.15 [required: >=3.9]
  ├─ bottleneck 1.6.1 [required: >=1.4.0]
  │  ├─ numpy 2.5.5 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ python 3.13.15 [required: any]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ certifi 2026.7.22 [required: >=2022.6.15.1]
  │  └─ python 3.13.15 [required: >=3.10]
  ├─ dask-core 2026.11.0 [required: >=2024.8.0]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ click 8.5.1 [required: >=8.1]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ cloudpickle 3.1.3 [required: >=3.0.0]
  │  │  └─ dependencies of cloudpickle displayed above
  │  ├─ fsspec 2026.9.0 [required: >=2021.9.0]
  │  │  └─ python 3.13.15 [required: >=3.11]
  │  ├─ packaging 26.3 [required: >=20.0]
  │  │  └─ dependencies of packaging displayed above
  │  ├─ partd 1.4.2 [required: >=1.4.0]
  │  │  ├─ locket 1.0.0 [required: any]
  │  │  │  └─ python 3.13.15 [required: >=2.7,!=3.0.*,!=3.1.*,!=3.2.*,!=3.3.*]
  │  │  ├─ python 3.13.15 [required: >=3.9]
  │  │  └─ toolz 1.2.0 [required: any]
  │  │     └─ python 3.13.15 [required: any]
  │  ├─ pyyaml 6.0.3 [required: >=5.4.1]
  │  │  └─ dependencies of pyyaml displayed above
  │  ├─ toolz 1.2.0 [required: >=0.12.0]
  │  │  └─ dependencies of toolz displayed above
  │  └─ importlib-metadata 9.0.1 [required: >=4.13.0]
  │     ├─ python 3.13.15 [required: any]
  │     └─ zipp 4.1.0 [required: >=3.20]
  │        └─ python 3.13.15 [required: any]
  ├─ fsspec 2026.9.0 [required: >=2023.4.0]
  │  └─ dependencies of fsspec displayed above
  ├─ h5py 3.16.0 [required: >=3.11.0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ cached-property 2.0.1 [required: any]
  │  │  └─ cached_property 2.0.1 [required: >=2.0.1,<2.0.2.0a0]
  │  │     └─ python 3.13.15 [required: any]
  │  ├─ hdf5 1.14.6 [required: >=1.14.6,<1.14.7.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libaec 1.1.8 [required: >=1.1.5,<2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  ├─ libcurl 8.22.0 [required: >=8.20.0,<9.0a0]
  │  │  │  └─ dependencies of libcurl displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libgfortran 16.2.0 [required: any]
  │  │  │  └─ dependencies of libgfortran displayed above
  │  │  ├─ libgfortran5 16.2.0 [required: >=14.3.0]
  │  │  │  └─ dependencies of libgfortran5 displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  └─ dependencies of libzlib displayed above
  │  │  └─ openssl 3.6.4 [required: >=3.5.6,<4.0a0]
  │  │     └─ dependencies of openssl displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ numpy 2.5.5 [required: >=1.25,<3]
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
  │  │  │  │  └─ python 3.13.15 [required: any]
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
  │  │  ├─ numpy 2.5.5 [required: >=1.10.4]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ pandas 3.1.2 [required: >=1.0.0]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  ├─ numpy 2.5.5 [required: >=1.25,<3]
  │  │  │  │  └─ dependencies of numpy displayed above
  │  │  │  ├─ python-dateutil 2.9.0.post0 [required: >=2.9.0]
  │  │  │  │  └─ dependencies of python-dateutil displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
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
  │  │     ├─ numpy 2.5.5 [required: any]
  │  │     │  └─ dependencies of numpy displayed above
  │  │     └─ python 3.13.15 [required: >=3.10]
  │  ├─ ipywidgets 8.1.9 [required: >=7.6,<9]
  │  │  └─ dependencies of ipywidgets displayed above
  │  ├─ pandas 3.1.2 [required: >=1.3.5]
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
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libsodium 1.0.22 [required: >=1.0.22,<1.0.23.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  │  └─ krb5 1.22.2 [required: >=1.22.2,<1.23.0a0]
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
  │  ├─ numpy 2.5.5 [required: any]
  │  │  └─ dependencies of numpy displayed above
  │  └─ python 3.13.15 [required: >=3.10]
  ├─ matplotlib-base 3.11.2 [required: >=3.8.4]
  │  └─ dependencies of matplotlib-base displayed above
  ├─ mpmath 1.4.1 [required: >=1.2.1]
  │  └─ python 3.13.15 [required: >=3.10]
  ├─ narwhals 2.31.0 [required: >=1.42.0]
  │  └─ dependencies of narwhals displayed above
  ├─ pandas 3.1.2 [required: >=2.2.2]
  │  └─ dependencies of pandas displayed above
  ├─ pyarrow 25.0.0 [required: >=16.0]
  │  ├─ libarrow-acero 25.0.0 [required: 25.0.0.*]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libarrow 25.0.0 [required: 25.0.0, hcc2f0d9_4_cpu]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ aws-crt-cpp 0.40.1 [required: >=0.40.1,<0.40.2.0a0]
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ aws-c-sdkutils 0.2.7 [required: >=0.2.7,<0.2.8.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  └─ aws-c-common 0.14.2 [required: >=0.14.2,<0.14.3.0a0]
  │  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │     └─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │        └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ aws-c-mqtt 0.16.0 [required: >=0.16.0,<0.16.1.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ aws-c-io 0.27.3 [required: >=0.27.3,<0.27.4.0a0]
  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  ├─ aws-c-cal 0.9.14 [required: >=0.9.14,<0.9.15.0a0]
  │  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  │  ├─ aws-c-common 0.14.2 [required: >=0.14.2,<0.14.3.0a0]
  │  │  │  │  │  │  │  │  └─ dependencies of aws-c-common displayed above
  │  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.7,<4.0a0]
  │  │  │  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  │  │  │  ├─ s2n 1.7.5 [required: >=1.7.5,<1.7.6.0a0]
  │  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.7,<4.0a0]
  │  │  │  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  │  │  │  └─ aws-c-common 0.14.2 [required: >=0.14.2,<0.14.3.0a0]
  │  │  │  │  │  │     └─ dependencies of aws-c-common displayed above
  │  │  │  │  │  ├─ aws-c-http 0.11.0 [required: >=0.11.0,<0.11.1.0a0]
  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  ├─ aws-c-compression 0.3.2 [required: >=0.3.2,<0.3.3.0a0]
  │  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  │  └─ aws-c-common 0.14.2 [required: >=0.14.2,<0.14.3.0a0]
  │  │  │  │  │  │  │     └─ dependencies of aws-c-common displayed above
  │  │  │  │  │  │  ├─ aws-c-io 0.27.3 [required: >=0.27.3,<0.27.4.0a0]
  │  │  │  │  │  │  │  └─ dependencies of aws-c-io displayed above
  │  │  │  │  │  │  ├─ aws-c-cal 0.9.14 [required: >=0.9.14,<0.9.15.0a0]
  │  │  │  │  │  │  │  └─ dependencies of aws-c-cal displayed above
  │  │  │  │  │  │  └─ aws-c-common 0.14.2 [required: >=0.14.2,<0.14.3.0a0]
  │  │  │  │  │  │     └─ dependencies of aws-c-common displayed above
  │  │  │  │  │  └─ aws-c-common 0.14.2 [required: >=0.14.2,<0.14.3.0a0]
  │  │  │  │  │     └─ dependencies of aws-c-common displayed above
  │  │  │  │  ├─ aws-c-auth 0.10.4 [required: >=0.10.4,<0.10.5.0a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ aws-c-http 0.11.0 [required: >=0.11.0,<0.11.1.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-c-http displayed above
  │  │  │  │  │  ├─ aws-c-io 0.27.3 [required: >=0.27.3,<0.27.4.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-c-io displayed above
  │  │  │  │  │  ├─ aws-c-cal 0.9.14 [required: >=0.9.14,<0.9.15.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-c-cal displayed above
  │  │  │  │  │  ├─ aws-c-sdkutils 0.2.7 [required: >=0.2.7,<0.2.8.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-c-sdkutils displayed above
  │  │  │  │  │  └─ aws-c-common 0.14.2 [required: >=0.14.2,<0.14.3.0a0]
  │  │  │  │  │     └─ dependencies of aws-c-common displayed above
  │  │  │  │  ├─ aws-c-s3 0.12.8 [required: >=0.12.8,<0.12.9.0a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ aws-c-io 0.27.3 [required: >=0.27.3,<0.27.4.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-c-io displayed above
  │  │  │  │  │  ├─ aws-c-http 0.11.0 [required: >=0.11.0,<0.11.1.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-c-http displayed above
  │  │  │  │  │  ├─ openssl 3.6.4 [required: >=3.5.7,<4.0a0]
  │  │  │  │  │  │  └─ dependencies of openssl displayed above
  │  │  │  │  │  ├─ aws-c-cal 0.9.14 [required: >=0.9.14,<0.9.15.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-c-cal displayed above
  │  │  │  │  │  ├─ aws-c-auth 0.10.4 [required: >=0.10.4,<0.10.5.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-c-auth displayed above
  │  │  │  │  │  ├─ aws-checksums 0.2.10 [required: >=0.2.10,<0.2.11.0a0]
  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  └─ aws-c-common 0.14.2 [required: >=0.14.2,<0.14.3.0a0]
  │  │  │  │  │  │     └─ dependencies of aws-c-common displayed above
  │  │  │  │  │  └─ aws-c-common 0.14.2 [required: >=0.14.2,<0.14.3.0a0]
  │  │  │  │  │     └─ dependencies of aws-c-common displayed above
  │  │  │  │  ├─ aws-c-common 0.14.2 [required: >=0.14.2,<0.14.3.0a0]
  │  │  │  │  │  └─ dependencies of aws-c-common displayed above
  │  │  │  │  ├─ aws-c-io 0.27.3 [required: >=0.27.3,<0.27.4.0a0]
  │  │  │  │  │  └─ dependencies of aws-c-io displayed above
  │  │  │  │  ├─ aws-c-event-stream 0.7.1 [required: >=0.7.1,<0.7.2.0a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  ├─ aws-checksums 0.2.10 [required: >=0.2.10,<0.2.11.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-checksums displayed above
  │  │  │  │  │  ├─ aws-c-common 0.14.2 [required: >=0.14.2,<0.14.3.0a0]
  │  │  │  │  │  │  └─ dependencies of aws-c-common displayed above
  │  │  │  │  │  └─ aws-c-io 0.27.3 [required: >=0.27.3,<0.27.4.0a0]
  │  │  │  │  │     └─ dependencies of aws-c-io displayed above
  │  │  │  │  ├─ aws-c-cal 0.9.14 [required: >=0.9.14,<0.9.15.0a0]
  │  │  │  │  │  └─ dependencies of aws-c-cal displayed above
  │  │  │  │  └─ aws-c-http 0.11.0 [required: >=0.11.0,<0.11.1.0a0]
  │  │  │  │     └─ dependencies of aws-c-http displayed above
  │  │  │  ├─ aws-sdk-cpp 1.11.833 [required: >=1.11.833,<1.11.834.0a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  ├─ aws-c-event-stream 0.7.1 [required: >=0.7.1,<0.7.2.0a0]
  │  │  │  │  │  └─ dependencies of aws-c-event-stream displayed above
  │  │  │  │  ├─ aws-c-common 0.14.2 [required: >=0.14.2,<0.14.3.0a0]
  │  │  │  │  │  └─ dependencies of aws-c-common displayed above
  │  │  │  │  ├─ libcurl 8.22.0 [required: >=8.21.0,<9.0a0]
  │  │  │  │  │  └─ dependencies of libcurl displayed above
  │  │  │  │  └─ aws-crt-cpp 0.40.1 [required: >=0.40.1,<0.40.2.0a0]
  │  │  │  │     └─ dependencies of aws-crt-cpp displayed above
  │  │  │  ├─ azure-core-cpp 1.16.3 [required: >=1.16.3,<1.16.4.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libcurl 8.22.0 [required: >=8.19.0,<9.0a0]
  │  │  │  │  │  └─ dependencies of libcurl displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.5,<4.0a0]
  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  ├─ azure-identity-cpp 1.13.3 [required: >=1.13.3,<1.13.4.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ azure-core-cpp 1.16.3 [required: >=1.16.3,<1.16.4.0a0]
  │  │  │  │  │  └─ dependencies of azure-core-cpp displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.7,<4.0a0]
  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  ├─ azure-storage-blobs-cpp 12.18.0 [required: >=12.18.0,<12.18.1.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ azure-core-cpp 1.16.3 [required: >=1.16.3,<1.16.4.0a0]
  │  │  │  │  │  └─ dependencies of azure-core-cpp displayed above
  │  │  │  │  ├─ azure-storage-common-cpp 12.14.0 [required: >=12.14.0,<12.14.1.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ azure-core-cpp 1.16.3 [required: >=1.16.3,<1.16.4.0a0]
  │  │  │  │  │  │  └─ dependencies of azure-core-cpp displayed above
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  ├─ libxml2 2.15.4 [required: any]
  │  │  │  │  │  │  └─ dependencies of libxml2 displayed above
  │  │  │  │  │  ├─ libxml2-16 2.15.4 [required: >=2.14.6]
  │  │  │  │  │  │  └─ dependencies of libxml2-16 displayed above
  │  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.7,<4.0a0]
  │  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ azure-storage-files-datalake-cpp 12.16.0 [required: >=12.16.0,<12.16.1.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ azure-core-cpp 1.16.3 [required: >=1.16.3,<1.16.4.0a0]
  │  │  │  │  │  └─ dependencies of azure-core-cpp displayed above
  │  │  │  │  ├─ azure-storage-blobs-cpp 12.18.0 [required: >=12.18.0,<12.18.1.0a0]
  │  │  │  │  │  └─ dependencies of azure-storage-blobs-cpp displayed above
  │  │  │  │  ├─ azure-storage-common-cpp 12.14.0 [required: >=12.14.0,<12.14.1.0a0]
  │  │  │  │  │  └─ dependencies of azure-storage-common-cpp displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ bzip2 1.0.8 [required: >=1.0.8,<2.0a0]
  │  │  │  │  └─ dependencies of bzip2 displayed above
  │  │  │  ├─ glog 0.7.1 [required: >=0.7.1,<0.8.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ gflags 2.3.1 [required: >=2.3.1,<2.4.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  └─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libabseil 20260526.0 [required: >=20260526.0,<20260527.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libbrotlidec 1.2.0 [required: >=1.2.0,<1.3.0a0]
  │  │  │  │  └─ dependencies of libbrotlidec displayed above
  │  │  │  ├─ libbrotlienc 1.2.0 [required: >=1.2.0,<1.3.0a0]
  │  │  │  │  └─ dependencies of libbrotlienc displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libgoogle-cloud 3.8.0 [required: >=3.8.0,<3.9.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libabseil 20260526.0 [required: >=20260526.0,<20260527.0a0]
  │  │  │  │  │  └─ dependencies of libabseil displayed above
  │  │  │  │  ├─ libcurl 8.22.0 [required: >=8.21.0,<9.0a0]
  │  │  │  │  │  └─ dependencies of libcurl displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libgrpc 1.82.1 [required: >=1.82.1,<1.83.0a0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ c-ares 1.34.8 [required: >=1.34.8,<2.0a0]
  │  │  │  │  │  │  └─ dependencies of c-ares displayed above
  │  │  │  │  │  ├─ libabseil 20260526.0 [required: >=20260526.0,<20260527.0a0]
  │  │  │  │  │  │  └─ dependencies of libabseil displayed above
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ libprotobuf 7.35.1 [required: >=7.35.1,<7.35.2.0a0]
  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  ├─ libabseil 20260526.0 [required: >=20260526.0,<20260527.0a0]
  │  │  │  │  │  │  │  └─ dependencies of libabseil displayed above
  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  │     └─ dependencies of libzlib displayed above
  │  │  │  │  │  ├─ libre2-11 2025.11.05 [required: >=2025.11.5]
  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  ├─ libabseil 20260526.0 [required: >=20260526.0,<20260527.0a0]
  │  │  │  │  │  │  │  └─ dependencies of libabseil displayed above
  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  │  ├─ openssl 3.6.4 [required: >=3.5.8,<4.0a0]
  │  │  │  │  │  │  └─ dependencies of openssl displayed above
  │  │  │  │  │  └─ re2 2025.11.05 [required: any]
  │  │  │  │  │     └─ libre2-11 2025.11.05 [required: 2025.11.05, hbb87c76_2]
  │  │  │  │  │        └─ dependencies of libre2-11 displayed above
  │  │  │  │  ├─ libopentelemetry-cpp 1.27.0 [required: >=1.27.0,<1.28.0a0]
  │  │  │  │  │  ├─ libabseil 20260526.0 [required: >=20260526.0,<20260527.0a0]
  │  │  │  │  │  │  └─ dependencies of libabseil displayed above
  │  │  │  │  │  ├─ libcurl 8.22.0 [required: >=8.21.0,<9.0a0]
  │  │  │  │  │  │  └─ dependencies of libcurl displayed above
  │  │  │  │  │  ├─ libgrpc 1.82.1 [required: >=1.82.0,<1.83.0a0]
  │  │  │  │  │  │  └─ dependencies of libgrpc displayed above
  │  │  │  │  │  ├─ libopentelemetry-cpp-headers 1.27.0 [required: 1.27.0, ha770c72_1]
  │  │  │  │  │  ├─ libprotobuf 7.35.1 [required: >=7.35.1,<7.35.2.0a0]
  │  │  │  │  │  │  └─ dependencies of libprotobuf displayed above
  │  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  │  ├─ nlohmann_json 3.12.0 [required: any]
  │  │  │  │  │  └─ prometheus-cpp 1.3.0 [required: >=1.3.0,<1.4.0a0]
  │  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │     ├─ libcurl 8.22.0 [required: >=8.22.0,<9.0a0]
  │  │  │  │  │     │  └─ dependencies of libcurl displayed above
  │  │  │  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │  │  │     ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │     │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  │     ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │     │  └─ dependencies of libzlib displayed above
  │  │  │  │  │     └─ zlib 1.3.2 [required: any]
  │  │  │  │  │        ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │        └─ libzlib 1.3.2 [required: 1.3.2, h25fd6f3_3]
  │  │  │  │  │           └─ dependencies of libzlib displayed above
  │  │  │  │  ├─ libprotobuf 7.35.1 [required: >=7.35.1,<7.35.2.0a0]
  │  │  │  │  │  └─ dependencies of libprotobuf displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.7,<4.0a0]
  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  ├─ libgoogle-cloud-storage 3.8.0 [required: >=3.8.0,<3.9.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libabseil 20260526.0 [required: any]
  │  │  │  │  │  └─ dependencies of libabseil displayed above
  │  │  │  │  ├─ libcrc32c 1.1.2 [required: >=1.1.2,<1.2.0a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libcurl 8.22.0 [required: any]
  │  │  │  │  │  └─ dependencies of libcurl displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libgoogle-cloud 3.8.0 [required: 3.8.0, hbc29df5_0]
  │  │  │  │  │  └─ dependencies of libgoogle-cloud displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  └─ openssl 3.6.4 [required: any]
  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  ├─ libopentelemetry-cpp 1.27.0 [required: >=1.27.0,<1.28.0a0]
  │  │  │  │  └─ dependencies of libopentelemetry-cpp displayed above
  │  │  │  ├─ libprotobuf 7.35.1 [required: >=7.35.1,<7.35.2.0a0]
  │  │  │  │  └─ dependencies of libprotobuf displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  ├─ lz4-c 1.10.0 [required: >=1.10.0,<1.11.0a0]
  │  │  │  │  └─ dependencies of lz4-c displayed above
  │  │  │  ├─ orc 2.3.1 [required: >=2.3.1,<2.3.2.0a0]
  │  │  │  │  ├─ tzdata 2026c [required: any]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ snappy 1.2.2 [required: >=1.2.2,<1.3.0a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libabseil 20260526.0 [required: *, cxx17*]
  │  │  │  │  │  └─ dependencies of libabseil displayed above
  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  ├─ libprotobuf 7.35.1 [required: >=7.35.1,<7.35.2.0a0]
  │  │  │  │  │  └─ dependencies of libprotobuf displayed above
  │  │  │  │  ├─ lz4-c 1.10.0 [required: >=1.10.0,<1.11.0a0]
  │  │  │  │  │  └─ dependencies of lz4-c displayed above
  │  │  │  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │  │     └─ dependencies of zstd displayed above
  │  │  │  ├─ snappy 1.2.2 [required: >=1.2.2,<1.3.0a0]
  │  │  │  │  └─ dependencies of snappy displayed above
  │  │  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │     └─ dependencies of zstd displayed above
  │  │  ├─ libarrow-compute 25.0.0 [required: 25.0.0, h53684a4_4_cpu]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libarrow 25.0.0 [required: 25.0.0, hcc2f0d9_4_cpu]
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
  │  ├─ libarrow-dataset 25.0.0 [required: 25.0.0.*]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libarrow 25.0.0 [required: 25.0.0, hcc2f0d9_4_cpu]
  │  │  │  └─ dependencies of libarrow displayed above
  │  │  ├─ libarrow-acero 25.0.0 [required: 25.0.0, h635bf11_4_cpu]
  │  │  │  └─ dependencies of libarrow-acero displayed above
  │  │  ├─ libarrow-compute 25.0.0 [required: 25.0.0, h53684a4_4_cpu]
  │  │  │  └─ dependencies of libarrow-compute displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libparquet 25.0.0 [required: 25.0.0, h7376487_4_cpu]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libarrow 25.0.0 [required: 25.0.0, hcc2f0d9_4_cpu]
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
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  └─ openssl 3.6.4 [required: >=3.5.9,<4.0a0]
  │  │  │  │     └─ dependencies of openssl displayed above
  │  │  │  └─ openssl 3.6.4 [required: >=3.5.7,<4.0a0]
  │  │  │     └─ dependencies of openssl displayed above
  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │     └─ dependencies of libstdcxx displayed above
  │  ├─ libarrow-substrait 25.0.0 [required: 25.0.0.*]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libabseil 20260526.0 [required: >=20260526.0,<20260527.0a0]
  │  │  │  └─ dependencies of libabseil displayed above
  │  │  ├─ libarrow 25.0.0 [required: 25.0.0, hcc2f0d9_4_cpu]
  │  │  │  └─ dependencies of libarrow displayed above
  │  │  ├─ libarrow-acero 25.0.0 [required: 25.0.0, h635bf11_4_cpu]
  │  │  │  └─ dependencies of libarrow-acero displayed above
  │  │  ├─ libarrow-dataset 25.0.0 [required: 25.0.0, h635bf11_4_cpu]
  │  │  │  └─ dependencies of libarrow-dataset displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libprotobuf 7.35.1 [required: >=7.35.1,<7.35.2.0a0]
  │  │  │  └─ dependencies of libprotobuf displayed above
  │  │  └─ libstdcxx 16.2.0 [required: >=14]
  │  │     └─ dependencies of libstdcxx displayed above
  │  ├─ libparquet 25.0.0 [required: 25.0.0.*]
  │  │  └─ dependencies of libparquet displayed above
  │  ├─ pyarrow-core 25.0.0 [required: 25.0.0, *_1_*]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libarrow 25.0.0 [required: 25.0.0.*, *cpu]
  │  │  │  └─ dependencies of libarrow displayed above
  │  │  ├─ libarrow-compute 25.0.0 [required: 25.0.0.*, *cpu]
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
  │  └─ dependencies of pytz displayed above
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
  │  │  │     ├─ backports.zstd 1.7.0 [required: >=1.0.0]
  │  │  │     │  ├─ python 3.13.15 [required: any]
  │  │  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │     │  │  └─ dependencies of libgcc displayed above
  │  │  │     │  ├─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │     │  │  └─ dependencies of zstd displayed above
  │  │  │     │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  │     ├─ brotli-python 1.2.0 [required: >=1.2.0]
  │  │  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │     │  │  └─ dependencies of libgcc displayed above
  │  │  │     │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │     │  │  └─ dependencies of libstdcxx displayed above
  │  │  │     │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  │     │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  │     ├─ h2 4.4.1 [required: >=4,<5]
  │  │  │     │  ├─ python 3.13.15 [required: any]
  │  │  │     │  ├─ hyperframe 6.1.0 [required: >=6.1,<7]
  │  │  │     │  │  └─ python 3.13.15 [required: >=3.9]
  │  │  │     │  └─ hpack 4.2.0 [required: >=4.2,<5]
  │  │  │     │     └─ python 3.13.15 [required: >=3.10]
  │  │  │     ├─ pysocks 1.7.1 [required: >=1.5.6,<2.0,!=1.5.7]
  │  │  │     │  ├─ __unix [required: any]
  │  │  │     │  └─ python 3.13.15 [required: >=3.9]
  │  │  │     └─ python 3.13.15 [required: >=3.11]
  │  │  ├─ python-dateutil 2.9.0.post0 [required: >=2.1,<3.0.0]
  │  │  │  └─ dependencies of python-dateutil displayed above
  │  │  ├─ jmespath 1.1.0 [required: >=0.7.1,<2.0.0]
  │  │  │  └─ dependencies of jmespath displayed above
  │  │  ├─ multidict 6.7.1 [required: >=6.0.0,<8.0.0]
  │  │  │  └─ dependencies of multidict displayed above
  │  │  ├─ wrapt 2.5.2 [required: >=1.10.10,<3.0.0]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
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
  │     │  │  │  └─ dependencies of libffi displayed above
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
  │     │  │  └─ dependencies of libexpat displayed above
  │     │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │     │  │  └─ dependencies of libzlib displayed above
  │     │  └─ libglib 2.90.0 [required: >=2.88.3,<3.0a0]
  │     │     └─ dependencies of libglib displayed above
  │     ├─ jeepney 0.9.0 [required: >=0.6]
  │     │  └─ dependencies of jeepney displayed above
  │     └─ python 3.13.15 [required: any]
  ├─ numpy 2.5.5 [required: >=1.22]
  │  └─ dependencies of numpy displayed above
  ├─ python 3.13.15 [required: >=3.11]
  ├─ pyvo 1.10.0 [required: >=1.5]
  │  ├─ astropy-base 8.0.3 [required: >=5]
  │  │  └─ dependencies of astropy-base displayed above
  │  ├─ python 3.13.15 [required: >=3.10]
  │  └─ requests 2.34.2 [required: any]
  │     ├─ python 3.13.15 [required: any]
  │     ├─ certifi 2026.7.22 [required: >=2023.5.7]
  │     │  └─ dependencies of certifi displayed above
  │     ├─ charset-normalizer 3.5.1 [required: >=2,<4]
  │     │  └─ python 3.13.15 [required: >=3.10]
  │     ├─ idna 3.20 [required: >=2.5,<4]
  │     │  └─ dependencies of idna displayed above
  │     └─ urllib3 2.8.0 [required: >=1.26,<3]
  │        └─ dependencies of urllib3 displayed above
  └─ requests 2.34.2 [required: >=2.26]
     └─ dependencies of requests displayed above
ccdproc==2.5.1
  ├─ astropy-base 8.0.3 [required: >=5.0.1]
  │  └─ dependencies of astropy-base displayed above
  ├─ astroscrappy 1.2.0 [required: >=1.1.0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ astropy-base 8.0.3 [required: any]
  │  │  └─ dependencies of astropy-base displayed above
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ numpy 2.5.5 [required: >=1.23,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ numpy 2.5.5 [required: >=1.24]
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
  │  │  ├─ numpy 2.5.5 [required: >=1.25,<3]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ dask 2026.11.0 [required: >=2024.4.1]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ dask-core 2026.11.0 [required: >=2026.11.0,<2026.11.1.0a0]
  │  │  │  └─ dependencies of dask-core displayed above
  │  │  ├─ distributed 2026.11.0 [required: >=2026.11.0,<2026.11.1.0a0]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  ├─ click 8.5.1 [required: >=8.0]
  │  │  │  │  └─ dependencies of click displayed above
  │  │  │  ├─ cloudpickle 3.1.3 [required: >=3.0.0]
  │  │  │  │  └─ dependencies of cloudpickle displayed above
  │  │  │  ├─ cytoolz 1.2.0 [required: >=0.12.0]
  │  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  │  ├─ toolz 1.2.0 [required: >=0.10.0]
  │  │  │  │  │  └─ dependencies of toolz displayed above
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  │  ├─ dask-core 2026.11.0 [required: >=2026.11.0,<2026.11.1.0a0]
  │  │  │  │  └─ dependencies of dask-core displayed above
  │  │  │  ├─ jinja2 3.1.6 [required: >=2.10.3]
  │  │  │  │  ├─ markupsafe 3.0.3 [required: >=2.0]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  │  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  │  │  └─ python 3.13.15 [required: any]
  │  │  │  ├─ locket 1.0.0 [required: >=1.0.0]
  │  │  │  │  └─ dependencies of locket displayed above
  │  │  │  ├─ msgpack-python 1.2.2 [required: >=1.0.2]
  │  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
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
  │  │  │  ├─ toolz 1.2.0 [required: >=0.12.0]
  │  │  │  │  └─ dependencies of toolz displayed above
  │  │  │  ├─ tornado 6.5.10 [required: >=6.2.0]
  │  │  │  │  └─ dependencies of tornado displayed above
  │  │  │  └─ zict 3.0.0 [required: >=3.0.0]
  │  │  │     └─ python 3.13.15 [required: >=3.9]
  │  │  ├─ cytoolz 1.2.0 [required: >=0.11.2]
  │  │  │  └─ dependencies of cytoolz displayed above
  │  │  ├─ lz4 4.4.5 [required: >=4.3.2]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  ├─ lz4-c 1.10.0 [required: >=1.10.0,<1.11.0a0]
  │  │  │  │  └─ dependencies of lz4-c displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  ├─ numpy 2.5.5 [required: >=1.26]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ pandas 3.1.2 [required: >=2.0]
  │  │  │  └─ dependencies of pandas displayed above
  │  │  ├─ bokeh 3.10.2 [required: >=3.1.0]
  │  │  │  ├─ contourpy 1.4.0 [required: >=1.2]
  │  │  │  │  └─ dependencies of contourpy displayed above
  │  │  │  ├─ jinja2 3.1.6 [required: >=2.9]
  │  │  │  │  └─ dependencies of jinja2 displayed above
  │  │  │  ├─ narwhals 2.31.0 [required: >=1.13]
  │  │  │  │  └─ dependencies of narwhals displayed above
  │  │  │  ├─ numpy 2.5.5 [required: >=1.16]
  │  │  │  │  └─ dependencies of numpy displayed above
  │  │  │  ├─ packaging 26.3 [required: >=16.8]
  │  │  │  │  └─ dependencies of packaging displayed above
  │  │  │  ├─ pillow 13.0.0 [required: >=7.1.0]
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
  │  │  └─ pyarrow 25.0.0 [required: >=16.0]
  │  │     └─ dependencies of pyarrow displayed above
  │  ├─ dask-image 2026.5.0 [required: >=2025.11.0]
  │  │  ├─ dask-core 2026.11.0 [required: >=2024.4.1]
  │  │  │  └─ dependencies of dask-core displayed above
  │  │  ├─ numpy 2.5.5 [required: >=1.18]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ pims 0.7 [required: >=0.4.1]
  │  │  │  ├─ imageio 2.38.2 [required: any]
  │  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  │  ├─ numpy 2.5.5 [required: any]
  │  │  │  │  │  └─ dependencies of numpy displayed above
  │  │  │  │  └─ pillow 13.0.0 [required: >=8.3.2]
  │  │  │  │     └─ dependencies of pillow displayed above
  │  │  │  ├─ jinja2 3.1.6 [required: any]
  │  │  │  │  └─ dependencies of jinja2 displayed above
  │  │  │  ├─ numpy 2.5.5 [required: >=1.19]
  │  │  │  │  └─ dependencies of numpy displayed above
  │  │  │  ├─ packaging 26.3 [required: any]
  │  │  │  │  └─ dependencies of packaging displayed above
  │  │  │  ├─ pillow 13.0.0 [required: any]
  │  │  │  │  └─ dependencies of pillow displayed above
  │  │  │  ├─ python 3.13.15 [required: >=3.9]
  │  │  │  ├─ slicerator 1.1.0 [required: >=1.1.0]
  │  │  │  │  └─ python 3.13.15 [required: >=3.9]
  │  │  │  └─ tifffile 2026.12.12 [required: any]
  │  │  │     ├─ python 3.13.15 [required: any]
  │  │  │     └─ numpy 2.5.5 [required: >=2.1]
  │  │  │        └─ dependencies of numpy displayed above
  │  │  ├─ python 3.13.15 [required: >=3.10]
  │  │  ├─ scipy 1.18.1 [required: >=1.7.0]
  │  │  │  └─ dependencies of scipy displayed above
  │  │  └─ tifffile 2026.12.12 [required: >=2020.10.1]
  │  │     └─ dependencies of tifffile displayed above
  │  ├─ fsspec 2026.9.0 [required: >=2021.9]
  │  │  └─ dependencies of fsspec displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ numpy 2.5.5 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ pillow 13.0.0 [required: >=10.0]
  │  │  └─ dependencies of pillow displayed above
  │  ├─ pyavm 0.9.10 [required: >=0.9.6]
  │  │  └─ python 3.13.15 [required: >=3.11]
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ scipy 1.18.1 [required: >=1.9]
  │  │  └─ dependencies of scipy displayed above
  │  ├─ shapely 2.2.0 [required: any]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ numpy 2.5.5 [required: >=1.25,<3]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  │  └─ geos 3.14.1 [required: >=3.14.1,<3.14.2.0a0]
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │     │  └─ dependencies of libgcc displayed above
  │  │     └─ libstdcxx 16.2.0 [required: >=15]
  │  │        └─ dependencies of libstdcxx displayed above
  │  └─ zarr 3.4.2 [required: >=2.17.0]
  │     ├─ python 3.13.15 [required: any]
  │     ├─ packaging 26.3 [required: >=22.0]
  │     │  └─ dependencies of packaging displayed above
  │     ├─ numpy 2.5.5 [required: >=2]
  │     │  └─ dependencies of numpy displayed above
  │     ├─ numcodecs 0.17.1 [required: >=0.16.6,!=0.17.0]
  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  ├─ libgcc 16.2.0 [required: >=15]
  │     │  │  └─ dependencies of libgcc displayed above
  │     │  ├─ msgpack-python 1.2.2 [required: any]
  │     │  │  └─ dependencies of msgpack-python displayed above
  │     │  ├─ numpy 2.5.5 [required: >=2.0]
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
  │  ├─ imageio 2.38.2 [required: >=2.33,!=2.35.0]
  │  │  └─ dependencies of imageio displayed above
  │  ├─ lazy-loader 0.6 [required: >=0.4]
  │  │  ├─ packaging 26.3 [required: any]
  │  │  │  └─ dependencies of packaging displayed above
  │  │  └─ python 3.13.15 [required: >=3.11]
  │  ├─ networkx 3.7 [required: >=3.0]
  │  │  └─ python 3.13.15 [required: any]
  │  ├─ numpy 2.5.5 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ packaging 26.3 [required: >=21.0]
  │  │  └─ dependencies of packaging displayed above
  │  ├─ pillow 13.0.0 [required: >=10.1]
  │  │  └─ dependencies of pillow displayed above
  │  ├─ python 3.13.15 [required: any]
  │  ├─ scipy 1.18.1 [required: >=1.11.4]
  │  │  └─ dependencies of scipy displayed above
  │  ├─ tifffile 2026.12.12 [required: >=2022.8.12]
  │  │  └─ dependencies of tifffile displayed above
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  └─ scipy 1.18.1 [required: any]
     └─ dependencies of scipy displayed above
choicemodels==0.3
  ├─ numpy 2.5.5 [required: >=1.21]
  │  └─ dependencies of numpy displayed above
  ├─ pandas 3.1.2 [required: >=1.5,<4]
  │  └─ dependencies of pandas displayed above
  ├─ patsy 1.0.3 [required: >=0.5]
  │  ├─ numpy 2.5.5 [required: >=1.4.0]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ packaging 26.3 [required: any]
  │  │  └─ dependencies of packaging displayed above
  │  └─ python 3.13.15 [required: any]
  ├─ python 3.13.15 [required: >=3.10]
  ├─ scipy 1.18.1 [required: >=1.7]
  │  └─ dependencies of scipy displayed above
  ├─ statsmodels 0.15.0 [required: >=0.13]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ numpy 2.5.5 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ scipy 1.18.1 [required: >=1.8,!=1.9.2]
  │  │  └─ dependencies of scipy displayed above
  │  ├─ pandas 3.1.2 [required: >=1.4,!=2.1.0]
  │  │  └─ dependencies of pandas displayed above
  │  ├─ patsy 1.0.3 [required: >=0.5.6]
  │  │  └─ dependencies of patsy displayed above
  │  ├─ packaging 26.3 [required: >=21.3]
  │  │  └─ dependencies of packaging displayed above
  │  ├─ formulaic 1.2.2 [required: >=1.1.0]
  │  │  ├─ interface_meta 1.3.0 [required: >=1.2]
  │  │  │  └─ python 3.13.15 [required: >=3.9]
  │  │  ├─ narwhals 2.31.0 [required: >=1.17]
  │  │  │  └─ dependencies of narwhals displayed above
  │  │  ├─ numpy 2.5.5 [required: >=1.20]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ pandas 3.1.2 [required: >=1.3]
  │  │  │  └─ dependencies of pandas displayed above
  │  │  ├─ python 3.13.15 [required: >=3.10]
  │  │  ├─ scipy 1.18.1 [required: >=1.6]
  │  │  │  └─ dependencies of scipy displayed above
  │  │  ├─ typing-extensions 4.16.0 [required: >=4.2]
  │  │  │  └─ dependencies of typing-extensions displayed above
  │  │  └─ wrapt 2.5.2 [required: >=1.17]
  │  │     └─ dependencies of wrapt displayed above
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  └─ tqdm 4.70.1 [required: >=4.64]
     ├─ python 3.13.15 [required: any]
     └─ __unix [required: any]
cssselect==1.6.0
  └─ python 3.13.15 [required: any]
emcee==3.1.6
  ├─ numpy 2.5.5 [required: any]
  │  └─ dependencies of numpy displayed above
  └─ python 3.13.15 [required: >=3.9]
flake8==7.5.0
  ├─ mccabe 0.7.0 [required: >=0.7.0,<0.8.0]
  │  └─ python 3.13.15 [required: >=3.9]
  ├─ pycodestyle 2.15.0 [required: >=2.15.0,<2.16.0]
  │  └─ python 3.13.15 [required: any]
  ├─ pyflakes 4.1.0 [required: >=4.1.0,<4.2.0]
  │  └─ python 3.13.15 [required: >=3.11]
  └─ python 3.13.15 [required: >=3.11]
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
     │     ├─ numpy 2.5.5 [required: any]
     │     │  └─ dependencies of numpy displayed above
     │     ├─ libgcc 16.2.0 [required: >=15]
     │     │  └─ dependencies of libgcc displayed above
     │     ├─ __glibc [required: >=2.17,<3.0.a0]
     │     ├─ libstdcxx 16.2.0 [required: >=15]
     │     │  └─ dependencies of libstdcxx displayed above
     │     └─ python_abi 3.13 [required: 3.13.*, *_cp313]
     └─ python 3.13.15 [required: >=3.10]
gatspy==0.3
  ├─ numpy 2.5.5 [required: any]
  │  └─ dependencies of numpy displayed above
  ├─ python 3.13.15 [required: any]
  └─ scipy 1.18.1 [required: any]
     └─ dependencies of scipy displayed above
hickle==5.0.4
  ├─ python 3.13.15 [required: any]
  ├─ numpy 2.5.5 [required: >=1.8,!=1.20]
  │  └─ dependencies of numpy displayed above
  ├─ h5py 3.16.0 [required: >=2.10.0]
  │  └─ dependencies of h5py displayed above
  └─ six 1.17.0 [required: any]
     └─ dependencies of six displayed above
jupyter-resource-usage==1.3.2
  ├─ jupyter_server 2.21.1 [required: >=2.0.0,<3]
  │  ├─ anyio 4.15.1 [required: >=3.1.0]
  │  │  ├─ idna 3.20 [required: >=2.8]
  │  │  │  └─ dependencies of idna displayed above
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ typing_extensions 4.16.0 [required: >=4.16.0]
  │  │     └─ dependencies of typing_extensions displayed above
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
  ├─ python 3.13.15 [required: >=3.11]
  └─ pyzmq 27.2.0 [required: >=19]
     └─ dependencies of pyzmq displayed above
lmfit==1.3.4
  ├─ asteval 1.0.10 [required: >=1.0.0]
  │  ├─ numpy 2.5.5 [required: >=1.22]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ pip 26.2.1 [required: any]
  │  │  └─ python 3.13.15 [required: >=3.13.0a0]
  │  ├─ python 3.13.15 [required: >=3.10]
  │  ├─ setuptools 84.0.0 [required: any]
  │  │  └─ python 3.13.15 [required: >=3.10]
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
  ├─ numpy 2.5.5 [required: >=1.19]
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
     ├─ numpy 2.5.5 [required: any]
     │  └─ dependencies of numpy displayed above
     └─ python 3.13.15 [required: >=3.9]
lxml==6.2.1
  ├─ python 3.13.15 [required: any]
  ├─ libgcc 16.2.0 [required: >=15]
  │  └─ dependencies of libgcc displayed above
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ libxslt 1.1.45 [required: >=1.1.45,<2.0a0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libxml2 2.15.4 [required: any]
  │  │  └─ dependencies of libxml2 displayed above
  │  └─ libxml2-16 2.15.4 [required: >=2.15.3]
  │     └─ dependencies of libxml2-16 displayed above
  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  └─ dependencies of libzlib displayed above
  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ libxml2 2.15.4 [required: any]
  │  └─ dependencies of libxml2 displayed above
  └─ libxml2-16 2.15.4 [required: >=2.15.4]
     └─ dependencies of libxml2-16 displayed above
openpyxl==3.1.5
  ├─ et_xmlfile 2.0.0 [required: any]
  │  └─ python 3.13.15 [required: >=3.9]
  ├─ libgcc 16.2.0 [required: >=15]
  │  └─ dependencies of libgcc displayed above
  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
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
  │  ├─ numpy 2.5.5 [required: >=1.22]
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
  │  ├─ numpy 2.5.5 [required: >=1.26]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ packaging 26.3 [required: >=19]
  │  │  └─ dependencies of packaging displayed above
  │  └─ python 3.13.15 [required: >=3.11]
  ├─ bottleneck 1.6.1 [required: >=1.4]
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
  │  ├─ numpy 2.5.5 [required: >=2.0]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ python 3.13.15 [required: >=3.12]
  │  ├─ scipy 1.18.1 [required: >=1.14.1]
  │  │  └─ dependencies of scipy displayed above
  │  └─ setuptools 84.0.0 [required: any]
  │     └─ dependencies of setuptools displayed above
  ├─ matplotlib-base 3.11.2 [required: >=3.10]
  │  └─ dependencies of matplotlib-base displayed above
  ├─ photutils-base 3.1.1 [required: >=3.1.1,<3.1.2.0a0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ astropy-base 8.0.3 [required: >=7.0]
  │  │  └─ dependencies of astropy-base displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ numpy 2.5.5 [required: >=2.0]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  └─ scipy 1.18.1 [required: >=1.15]
  │     └─ dependencies of scipy displayed above
  ├─ python 3.13.15 [required: >=3.12]
  ├─ rasterio 1.5.2 [required: >=1.4]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ libgdal-core 3.13.3 [required: >=3.13.3,<3.14.0a0]
  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libdeflate 1.25 [required: >=1.25,<1.26.0a0]
  │  │  │  └─ dependencies of libdeflate displayed above
  │  │  ├─ libpng 1.6.58 [required: >=1.6.58,<1.7.0a0]
  │  │  │  └─ dependencies of libpng displayed above
  │  │  ├─ libjpeg-turbo 3.2.0 [required: >=3.2.0,<4.0a0]
  │  │  │  └─ dependencies of libjpeg-turbo displayed above
  │  │  ├─ giflib 6.1.3 [required: >=6.1.3,<6.2.0a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ geos 3.14.1 [required: >=3.14.1,<3.14.2.0a0]
  │  │  │  └─ dependencies of geos displayed above
  │  │  ├─ xerces-c 3.3.0 [required: >=3.3.0,<3.4.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ icu 78.3 [required: >=78.3,<79.0a0]
  │  │  │  │  └─ dependencies of icu displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libnsl 2.0.1 [required: >=2.0.1,<2.1.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  └─ libgcc 16.2.0 [required: >=13]
  │  │  │  │     └─ dependencies of libgcc displayed above
  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  ├─ json-c 0.18 [required: >=0.18,<0.19.0a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ proj 9.9.0 [required: >=9.9.0,<9.10.0a0]
  │  │  │  ├─ sqlite 3.53.4 [required: any]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ icu 78.3 [required: >=78.3,<79.0a0]
  │  │  │  │  │  └─ dependencies of icu displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libsqlite 3.53.4 [required: 3.53.4, h13e7031_1]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  ├─ icu 78.3 [required: >=78.3,<79.0a0]
  │  │  │  │  │  │  └─ dependencies of icu displayed above
  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │     └─ dependencies of libzlib displayed above
  │  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  │  ├─ ncurses 6.6 [required: >=6.6,<7.0a0]
  │  │  │  │  │  └─ dependencies of ncurses displayed above
  │  │  │  │  └─ readline 8.3 [required: >=8.3,<9.0a0]
  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │  │     └─ ncurses 6.6 [required: >=6.6,<7.0a0]
  │  │  │  │        └─ dependencies of ncurses displayed above
  │  │  │  ├─ libtiff 4.7.2 [required: >=4.7.2,<4.8.0a0]
  │  │  │  │  └─ dependencies of libtiff displayed above
  │  │  │  ├─ libcurl 8.22.0 [required: >=8.22.0,<9.0a0]
  │  │  │  │  └─ dependencies of libcurl displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  └─ libsqlite 3.53.4 [required: >=3.53.4,<4.0a0]
  │  │  │     └─ dependencies of libsqlite displayed above
  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  └─ dependencies of libzlib displayed above
  │  │  ├─ libsqlite 3.53.4 [required: >=3.53.4,<4.0a0]
  │  │  │  └─ dependencies of libsqlite displayed above
  │  │  ├─ libwebp-base 1.6.0 [required: >=1.6.0,<2.0a0]
  │  │  │  └─ dependencies of libwebp-base displayed above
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
  │  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  │  └─ dependencies of libiconv displayed above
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
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ librttopo 1.1.0 [required: >=1.1.0,<1.2.0a0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ geos 3.14.1 [required: >=3.14.1,<3.14.2.0a0]
  │  │  │  │  │  └─ dependencies of geos displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libsqlite 3.53.4 [required: >=3.53.4,<4.0a0]
  │  │  │  │  └─ dependencies of libsqlite displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libxml2 2.15.4 [required: any]
  │  │  │  │  └─ dependencies of libxml2 displayed above
  │  │  │  ├─ libxml2-16 2.15.4 [required: >=2.15.4]
  │  │  │  │  └─ dependencies of libxml2-16 displayed above
  │  │  │  ├─ libxml2-devel 2.15.4 [required: any]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ icu 78.3 [required: >=78.3,<79.0a0]
  │  │  │  │  │  └─ dependencies of icu displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  │  │  │  └─ dependencies of libiconv displayed above
  │  │  │  │  ├─ liblzma 5.8.3 [required: >=5.8.3,<6.0a0]
  │  │  │  │  │  └─ dependencies of liblzma displayed above
  │  │  │  │  ├─ libxml2 2.15.4 [required: 2.15.4, h7df9aa5_0]
  │  │  │  │  │  └─ dependencies of libxml2 displayed above
  │  │  │  │  ├─ libxml2-16 2.15.4 [required: 2.15.4, hf3af7cc_0]
  │  │  │  │  │  └─ dependencies of libxml2-16 displayed above
  │  │  │  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │     └─ dependencies of libzlib displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  ├─ proj 9.9.0 [required: >=9.9.0,<9.10.0a0]
  │  │  │  │  └─ dependencies of proj displayed above
  │  │  │  ├─ sqlite 3.53.4 [required: any]
  │  │  │  │  └─ dependencies of sqlite displayed above
  │  │  │  └─ zlib 1.3.2 [required: any]
  │  │  │     └─ dependencies of zlib displayed above
  │  │  ├─ libarchive 3.8.9 [required: >=3.8.9,<3.9.0a0]
  │  │  │  └─ dependencies of libarchive displayed above
  │  │  ├─ libjxl 0.12.0 [required: >=0.12.0,<0.13.0a0]
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libbrotlienc 1.2.0 [required: >=1.2.0,<1.3.0a0]
  │  │  │  │  └─ dependencies of libbrotlienc displayed above
  │  │  │  ├─ libbrotlidec 1.2.0 [required: >=1.2.0,<1.3.0a0]
  │  │  │  │  └─ dependencies of libbrotlidec displayed above
  │  │  │  └─ libhwy 1.4.0 [required: >=1.4.0,<1.5.0a0]
  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │     └─ libstdcxx 16.2.0 [required: >=15]
  │  │  │        └─ dependencies of libstdcxx displayed above
  │  │  ├─ libexpat 2.8.5 [required: >=2.8.1,<3.0a0]
  │  │  │  └─ dependencies of libexpat displayed above
  │  │  ├─ muparser 2.3.5 [required: >=2.3.5,<2.4.0a0]
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ lz4-c 1.10.0 [required: >=1.10.0,<1.11.0a0]
  │  │  │  └─ dependencies of lz4-c displayed above
  │  │  ├─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │  └─ dependencies of zstd displayed above
  │  │  ├─ openssl 3.6.4 [required: >=3.5.8,<4.0a0]
  │  │  │  └─ dependencies of openssl displayed above
  │  │  ├─ pcre2 10.47 [required: >=10.47,<10.48.0a0]
  │  │  │  └─ dependencies of pcre2 displayed above
  │  │  ├─ blosc 1.21.7 [required: >=1.21.6,<2.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  ├─ lz4-c 1.10.0 [required: >=1.10.0,<1.11.0a0]
  │  │  │  │  └─ dependencies of lz4-c displayed above
  │  │  │  ├─ snappy 1.2.2 [required: >=1.2.2,<1.3.0a0]
  │  │  │  │  └─ dependencies of snappy displayed above
  │  │  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │     └─ dependencies of zstd displayed above
  │  │  ├─ liblzma 5.8.3 [required: >=5.8.3,<6.0a0]
  │  │  │  └─ dependencies of liblzma displayed above
  │  │  ├─ lerc 4.2.0 [required: >=4.2.0,<5.0a0]
  │  │  │  └─ dependencies of lerc displayed above
  │  │  ├─ libcurl 8.22.0 [required: >=8.22.0,<9.0a0]
  │  │  │  └─ dependencies of libcurl displayed above
  │  │  ├─ libxml2 2.15.4 [required: any]
  │  │  │  └─ dependencies of libxml2 displayed above
  │  │  └─ libxml2-16 2.15.4 [required: >=2.15.4]
  │  │     └─ dependencies of libxml2-16 displayed above
  │  ├─ cligj 0.7.2 [required: >=0.5]
  │  │  ├─ click 8.5.1 [required: >=4.0]
  │  │  │  └─ dependencies of click displayed above
  │  │  └─ python 3.13.15 [required: >=3.9,<4.0]
  │  ├─ snuggs 1.4.7 [required: >=1.4.1]
  │  │  ├─ numpy 2.5.5 [required: any]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ pyparsing 3.3.4 [required: >=2.1.6]
  │  │  │  └─ dependencies of pyparsing displayed above
  │  │  └─ python 3.13.15 [required: >=3.9]
  │  ├─ click-plugins 1.1.1.2 [required: any]
  │  │  ├─ click 8.5.1 [required: >=4.0]
  │  │  │  └─ dependencies of click displayed above
  │  │  └─ python 3.13.15 [required: >=3.9]
  │  ├─ proj 9.9.0 [required: >=9.9.0,<9.10.0a0]
  │  │  └─ dependencies of proj displayed above
  │  ├─ affine 3.0.1 [required: any]
  │  │  ├─ attrs 26.1.0 [required: >=21.3.0]
  │  │  │  └─ dependencies of attrs displayed above
  │  │  └─ python 3.13.15 [required: >=3.10]
  │  ├─ attrs 26.1.0 [required: any]
  │  │  └─ dependencies of attrs displayed above
  │  ├─ certifi 2026.7.22 [required: any]
  │  │  └─ dependencies of certifi displayed above
  │  ├─ click 8.5.1 [required: >=4.0,!=8.2.*]
  │  │  └─ dependencies of click displayed above
  │  ├─ numpy 2.5.5 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ pyparsing 3.3.4 [required: >=3.0]
  │  │  └─ dependencies of pyparsing displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ regions 0.13 [required: >=0.10]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ astropy-base 8.0.3 [required: >=7.0]
  │  │  └─ dependencies of astropy-base displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ matplotlib-base 3.11.2 [required: >=3.10]
  │  │  └─ dependencies of matplotlib-base displayed above
  │  ├─ numpy 2.5.5 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ shapely 2.2.0 [required: >=2.1]
  │  └─ dependencies of shapely displayed above
  └─ tqdm 4.70.1 [required: >=4.67]
     └─ dependencies of tqdm displayed above
plotnine==0.15.9
  ├─ matplotlib-base 3.11.2 [required: >=3.8.0]
  │  └─ dependencies of matplotlib-base displayed above
  ├─ mizani 0.14.6 [required: >=0.14.0,<0.15.0]
  │  ├─ numpy 2.5.5 [required: >=1.23.5]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ pandas 3.1.2 [required: >=2.2.0]
  │  │  └─ dependencies of pandas displayed above
  │  ├─ python 3.13.15 [required: >=3.11]
  │  ├─ python-dateutil 2.9.0.post0 [required: any]
  │  │  └─ dependencies of python-dateutil displayed above
  │  ├─ scipy 1.18.1 [required: >=1.8.0]
  │  │  └─ dependencies of scipy displayed above
  │  └─ tzdata 2026c [required: any]
  ├─ numpy 2.5.5 [required: >=1.23.5]
  │  └─ dependencies of numpy displayed above
  ├─ pandas 3.1.2 [required: >=2.2.0]
  │  └─ dependencies of pandas displayed above
  ├─ python 3.13.15 [required: >=3.11]
  ├─ scipy 1.18.1 [required: >=1.8.0]
  │  └─ dependencies of scipy displayed above
  └─ statsmodels 0.15.0 [required: >=0.14.6]
     └─ dependencies of statsmodels displayed above
pylogit==1.0.1
  ├─ future 1.0.0 [required: >=0.16]
  │  └─ dependencies of future displayed above
  ├─ numpy 2.5.5 [required: >=1.10.2]
  │  └─ dependencies of numpy displayed above
  ├─ pandas 3.1.2 [required: >=0.16.2]
  │  └─ dependencies of pandas displayed above
  ├─ python 3.13.15 [required: >=3.9]
  ├─ scipy 1.18.1 [required: >=0.16.1]
  │  └─ dependencies of scipy displayed above
  ├─ statsmodels 0.15.0 [required: >=0.6.1]
  │  └─ dependencies of statsmodels displayed above
  └─ tqdm 4.70.1 [required: >=4.15.0]
     └─ dependencies of tqdm displayed above
pytables==3.11.1
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ blosc 1.21.7 [required: >=1.21.7,<2.0a0]
  │  └─ dependencies of blosc displayed above
  ├─ bzip2 1.0.8 [required: >=1.0.8,<2.0a0]
  │  └─ dependencies of bzip2 displayed above
  ├─ c-blosc2 3.6.1 [required: >=3.6.0,<3.7.0a0]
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
  │  ├─ numpy 2.5.5 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  ├─ numpy 2.5.5 [required: >=1.25,<3]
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
  │  ├─ matplotlib-base 3.11.2 [required: >=3.4,!=3.6.1]
  │  │  └─ dependencies of matplotlib-base displayed above
  │  ├─ numpy 2.5.5 [required: >=1.20,!=1.24.0]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ pandas 3.1.2 [required: >=1.2]
  │  │  └─ dependencies of pandas displayed above
  │  ├─ python 3.13.15 [required: >=3.9]
  │  └─ scipy 1.18.1 [required: >=1.7]
  │     └─ dependencies of scipy displayed above
  └─ statsmodels 0.15.0 [required: >=0.12]
     └─ dependencies of statsmodels displayed above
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
  │  │  └─ python 3.13.15 [required: >=3.10]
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
  │     │  ├─ python 3.13.15 [required: any]
  │     │  └─ typing_extensions 4.16.0 [required: any]
  │     │     └─ dependencies of typing_extensions displayed above
  │     └─ python 3.13.15 [required: >=3.10]
  ├─ typing_extensions 4.16.0 [required: >=4.15.0,<5.0]
  │  └─ dependencies of typing_extensions displayed above
  ├─ urllib3 2.8.0 [required: >=2.6.3,<3.0]
  │  └─ dependencies of urllib3 displayed above
  └─ websocket-client 1.9.2 [required: >=1.8.0,<2.0]
     └─ dependencies of websocket-client displayed above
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
  │  │  ├─ numpy 2.5.5 [required: >=1.23,<3]
  │  │  │  └─ dependencies of numpy displayed above
  │  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  │  └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ murmurhash 1.0.16 [required: >=1.0.2,<1.1.0]
  │  │  └─ dependencies of murmurhash displayed above
  │  ├─ numpy 2.5.5 [required: >=1.25,<3]
  │  │  └─ dependencies of numpy displayed above
  │  ├─ packaging 26.3 [required: >=20.0]
  │  │  └─ dependencies of packaging displayed above
  │  ├─ preshed 3.0.16 [required: >=3.0.2,<3.1.0]
  │  │  └─ dependencies of preshed displayed above
  │  ├─ pydantic 2.13.5 [required: >=2.0.0,<3.0.0]
  │  │  ├─ typing-inspection 0.4.4 [required: >=0.4.2]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  └─ typing_extensions 4.16.0 [required: >=4.15.0]
  │  │  │     └─ dependencies of typing_extensions displayed above
  │  │  ├─ typing_extensions 4.16.0 [required: >=4.14.1]
  │  │  │  └─ dependencies of typing_extensions displayed above
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ annotated-types 0.8.0 [required: >=0.6.0]
  │  │  │  ├─ python 3.13.15 [required: >=3.10]
  │  │  │  └─ typing-extensions 4.16.0 [required: >=4.0.0]
  │  │  │     └─ dependencies of typing-extensions displayed above
  │  │  └─ pydantic-core 2.46.5 [required: 2.46.5]
  │  │     ├─ python 3.13.15 [required: any]
  │  │     ├─ typing-extensions 4.16.0 [required: >=4.6.0,!=4.7.0]
  │  │     │  └─ dependencies of typing-extensions displayed above
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │     │  └─ dependencies of libgcc displayed above
  │  │     └─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ python 3.13.15 [required: >=3.13,<3.14.0a0]
  │  ├─ python_abi 3.13 [required: 3.13.*, *_cp313]
  │  ├─ setuptools 84.0.0 [required: any]
  │  │  └─ dependencies of setuptools displayed above
  │  ├─ srsly 2.5.5 [required: >=2.4.0,<3.1.0]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  ├─ catalogue 2.0.10 [required: >=2.0.3,<2.1.0]
  │  │  │  └─ dependencies of catalogue displayed above
  │  │  ├─ cloudpickle 3.1.3 [required: >=2.2.0]
  │  │  │  └─ dependencies of cloudpickle displayed above
  │  │  ├─ msgpack-python 1.2.2 [required: >=1.1]
  │  │  │  └─ dependencies of msgpack-python displayed above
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
  ├─ typer 0.29.4 [required: >=0.3.0,<1.0.0]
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
  ├─ click 8.5.1 [required: >=8.2.1,<9.0.0]
  │  └─ dependencies of click displayed above
  ├─ weasel 1.1.0 [required: >=1.0.1,<2.0.0]
  │  ├─ click 8.5.1 [required: >=8.0.0,<9.0.0]
  │  │  └─ dependencies of click displayed above
  │  ├─ python 3.13.15 [required: any]
  │  ├─ cloudpathlib 0.26.0 [required: >=0.7.0]
  │  │  ├─ python 3.13.15 [required: >=3.11]
  │  │  └─ typing_extensions 4.16.0 [required: any]
  │  │     └─ dependencies of typing_extensions displayed above
  │  ├─ confection 1.3.4 [required: >=1.3.4,<2.0.0]
  │  │  └─ dependencies of confection displayed above
  │  ├─ smart-open 10.0.5 [required: >=5.2.1]
  │  │  └─ smart_open 10.0.5 [required: ==10.0.5, pyh5ded981_0]
  │  │     ├─ python 3.13.15 [required: any]
  │  │     └─ wrapt 2.5.2 [required: any]
  │  │        └─ dependencies of wrapt displayed above
  │  ├─ srsly 2.5.5 [required: >=2.4.3]
  │  │  └─ dependencies of srsly displayed above
  │  ├─ typer 0.29.4 [required: >=0.3.0]
  │  │  └─ dependencies of typer displayed above
  │  ├─ typer-slim 0.24.0 [required: >=0.3.0,<1.0.0]
  │  │  ├─ python 3.13.15 [required: any]
  │  │  └─ typer 0.29.4 [required: >=0.23.0]
  │  │     └─ dependencies of typer displayed above
  │  ├─ wasabi 1.1.3 [required: >=0.9.1]
  │  │  └─ dependencies of wasabi displayed above
  │  ├─ httpx 0.28.1 [required: >=0.24.0]
  │  │  ├─ anyio 4.15.1 [required: any]
  │  │  │  └─ dependencies of anyio displayed above
  │  │  ├─ certifi 2026.7.22 [required: any]
  │  │  │  └─ dependencies of certifi displayed above
  │  │  ├─ httpcore 1.0.9 [required: 1.*]
  │  │  │  ├─ python 3.13.15 [required: any]
  │  │  │  ├─ h11 0.16.0 [required: >=0.16]
  │  │  │  │  └─ dependencies of h11 displayed above
  │  │  │  ├─ h2 4.4.1 [required: >=3,<5]
  │  │  │  │  └─ dependencies of h2 displayed above
  │  │  │  ├─ sniffio 1.3.1 [required: 1.*]
  │  │  │  │  └─ dependencies of sniffio displayed above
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
  └─ numpy 2.5.5 [required: >=1.25,<3]
     └─ dependencies of numpy displayed above
textblob==0.20.1
  ├─ nltk 3.10.4 [required: >=3.1]
  │  ├─ python 3.13.15 [required: any]
  │  ├─ click 8.5.1 [required: any]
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
unidecode==1.4.0
  └─ python 3.13.15 [required: any]
xlrd==2.0.2
  └─ python 3.13.15 [required: >=3.10]
r-rcurl==1.98_1.19
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ libcurl 8.22.0 [required: >=8.20.0,<9.0a0]
  │  └─ dependencies of libcurl displayed above
  ├─ libgcc 16.2.0 [required: >=14]
  │  └─ dependencies of libgcc displayed above
  ├─ liblzma 5.8.3 [required: >=5.8.3,<6.0a0]
  │  └─ dependencies of liblzma displayed above
  ├─ libxml2 2.15.4 [required: any]
  │  └─ dependencies of libxml2 displayed above
  ├─ libxml2-16 2.15.4 [required: >=2.14.6]
  │  └─ dependencies of libxml2-16 displayed above
  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  └─ dependencies of libzlib displayed above
  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ _openmp_mutex 4.5 [required: >=4.5]
  │  │  └─ dependencies of _openmp_mutex displayed above
  │  ├─ _r-mutex 1.0.1 [required: 1.*, anacondar_1]
  │  ├─ bwidget 1.10.1 [required: any]
  │  │  └─ tk 8.6.13 [required: any]
  │  │     └─ dependencies of tk displayed above
  │  ├─ bzip2 1.0.8 [required: >=1.0.8,<2.0a0]
  │  │  └─ dependencies of bzip2 displayed above
  │  ├─ cairo 1.18.6 [required: >=1.18.4,<2.0a0]
  │  │  └─ dependencies of cairo displayed above
  │  ├─ curl 8.22.0 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ krb5 1.22.2 [required: >=1.22.2,<1.23.0a0]
  │  │  │  └─ dependencies of krb5 displayed above
  │  │  ├─ libcurl 8.22.0 [required: 8.22.0, ha042cf0_0]
  │  │  │  └─ dependencies of libcurl displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libpsl 0.23.1 [required: >=0.23.1,<0.24.0a0]
  │  │  │  └─ dependencies of libpsl displayed above
  │  │  ├─ libssh2 1.11.1 [required: >=1.11.1,<2.0a0]
  │  │  │  └─ dependencies of libssh2 displayed above
  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  └─ dependencies of libzlib displayed above
  │  │  ├─ openssl 3.6.4 [required: >=3.5.8,<4.0a0]
  │  │  │  └─ dependencies of openssl displayed above
  │  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │     └─ dependencies of zstd displayed above
  │  ├─ gcc_linux-64 16.2.0 [required: >=14]
  │  │  ├─ gcc_impl_linux-64 16.2.0 [required: 16.2.0.*]
  │  │  │  ├─ binutils_impl_linux-64 2.46.1 [required: >=2.46.1]
  │  │  │  │  ├─ ld_impl_linux-64 2.46.1 [required: 2.46.1, default_hbd61a6d_102]
  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │  │  │     └─ dependencies of zstd displayed above
  │  │  │  │  ├─ sysroot_linux-64 2.39 [required: any]
  │  │  │  │  │  ├─ __glibc [required: >=2.39]
  │  │  │  │  │  ├─ kernel-headers_linux-64 6.12.0 [required: 6.12.0, he073ed8_6]
  │  │  │  │  │  └─ tzdata 2026c [required: any]
  │  │  │  │  └─ zstd 1.5.7 [required: >=1.5.7,<1.6.0a0]
  │  │  │  │     └─ dependencies of zstd displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=16.2.0]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libgcc-devel_linux-64 16.2.0 [required: 16.2.0, he3ce08f_107]
  │  │  │  │  └─ __unix [required: any]
  │  │  │  ├─ libgomp 16.2.0 [required: >=16.2.0]
  │  │  │  │  └─ dependencies of libgomp displayed above
  │  │  │  ├─ libsanitizer 16.2.0 [required: 16.2.0, h3048135_7]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=16.2.0]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ libstdcxx 16.2.0 [required: >=16.2.0]
  │  │  │  │     └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=16.2.0]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libstdcxx-devel_linux-64 16.2.0 [required: 16.2.0, h86e191b_107]
  │  │  │  │  └─ __unix [required: any]
  │  │  │  └─ sysroot_linux-64 2.39 [required: any]
  │  │  │     └─ dependencies of sysroot_linux-64 displayed above
  │  │  ├─ binutils_linux-64 2.46.1 [required: any]
  │  │  │  └─ binutils_impl_linux-64 2.46.1 [required: 2.46.1, default_hfdba357_102]
  │  │  │     └─ dependencies of binutils_impl_linux-64 displayed above
  │  │  └─ sysroot_linux-64 2.39 [required: any]
  │  │     └─ dependencies of sysroot_linux-64 displayed above
  │  ├─ gfortran_impl_linux-64 16.2.0 [required: any]
  │  │  ├─ gcc_impl_linux-64 16.2.0 [required: 16.2.0.*]
  │  │  │  └─ dependencies of gcc_impl_linux-64 displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=16.2.0]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libgfortran5 16.2.0 [required: >=16.2.0]
  │  │  │  └─ dependencies of libgfortran5 displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=16.2.0]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  └─ sysroot_linux-64 2.39 [required: any]
  │  │     └─ dependencies of sysroot_linux-64 displayed above
  │  ├─ gsl 2.7 [required: >=2.7,<2.8.0a0]
  │  │  ├─ libblas 3.11.0 [required: >=3.8.0,<4.0a0]
  │  │  │  └─ dependencies of libblas displayed above
  │  │  ├─ libcblas 3.11.0 [required: >=3.8.0,<4.0a0]
  │  │  │  └─ dependencies of libcblas displayed above
  │  │  └─ libgcc-ng 16.2.0 [required: >=9.3.0]
  │  │     └─ libgcc 16.2.0 [required: 16.2.0, ha9f2e26_7]
  │  │        └─ dependencies of libgcc displayed above
  │  ├─ gxx_linux-64 16.2.0 [required: >=14]
  │  │  ├─ gxx_impl_linux-64 16.2.0 [required: 16.2.0.*]
  │  │  │  ├─ gcc_impl_linux-64 16.2.0 [required: 16.2.0, h9891192_7]
  │  │  │  │  └─ dependencies of gcc_impl_linux-64 displayed above
  │  │  │  ├─ libstdcxx-devel_linux-64 16.2.0 [required: 16.2.0, h86e191b_107]
  │  │  │  │  └─ dependencies of libstdcxx-devel_linux-64 displayed above
  │  │  │  ├─ sysroot_linux-64 2.39 [required: any]
  │  │  │  │  └─ dependencies of sysroot_linux-64 displayed above
  │  │  │  └─ tzdata 2026c [required: any]
  │  │  ├─ gcc_linux-64 16.2.0 [required: ==16.2.0, h0ab548f_2]
  │  │  │  └─ dependencies of gcc_linux-64 displayed above
  │  │  ├─ binutils_linux-64 2.46.1 [required: any]
  │  │  │  └─ dependencies of binutils_linux-64 displayed above
  │  │  └─ sysroot_linux-64 2.39 [required: any]
  │  │     └─ dependencies of sysroot_linux-64 displayed above
  │  ├─ icu 78.3 [required: >=78.3,<79.0a0]
  │  │  └─ dependencies of icu displayed above
  │  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  └─ dependencies of libblas displayed above
  │  ├─ libcurl 8.22.0 [required: >=8.20.0,<9.0a0]
  │  │  └─ dependencies of libcurl displayed above
  │  ├─ libdeflate 1.25 [required: >=1.25,<1.26.0a0]
  │  │  └─ dependencies of libdeflate displayed above
  │  ├─ libexpat 2.8.5 [required: >=2.8.1,<3.0a0]
  │  │  └─ dependencies of libexpat displayed above
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libgfortran 16.2.0 [required: any]
  │  │  └─ dependencies of libgfortran displayed above
  │  ├─ libgfortran5 16.2.0 [required: >=14.3.0]
  │  │  └─ dependencies of libgfortran5 displayed above
  │  ├─ libglib 2.90.0 [required: >=2.88.1,<3.0a0]
  │  │  └─ dependencies of libglib displayed above
  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  └─ dependencies of libiconv displayed above
  │  ├─ libjpeg-turbo 3.2.0 [required: >=3.1.4.1,<4.0a0]
  │  │  └─ dependencies of libjpeg-turbo displayed above
  │  ├─ liblapack 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  └─ dependencies of liblapack displayed above
  │  ├─ liblzma 5.8.3 [required: >=5.8.3,<6.0a0]
  │  │  └─ dependencies of liblzma displayed above
  │  ├─ libpng 1.6.58 [required: >=1.6.58,<1.7.0a0]
  │  │  └─ dependencies of libpng displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ libtiff 4.7.2 [required: >=4.7.1,<4.8.0a0]
  │  │  └─ dependencies of libtiff displayed above
  │  ├─ libuuid 2.42.4 [required: >=2.42.1,<3.0a0]
  │  │  └─ dependencies of libuuid displayed above
  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  └─ dependencies of libzlib displayed above
  │  ├─ make 4.4.1 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │     └─ dependencies of libgcc displayed above
  │  ├─ pango 1.58.2 [required: >=1.56.4,<2.0a0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ cairo 1.18.6 [required: >=1.18.4,<2.0a0]
  │  │  │  └─ dependencies of cairo displayed above
  │  │  ├─ fontconfig 2.18.3 [required: >=2.18.3,<3.0a0]
  │  │  │  └─ dependencies of fontconfig displayed above
  │  │  ├─ fonts-conda-ecosystem 1 [required: any]
  │  │  │  └─ dependencies of fonts-conda-ecosystem displayed above
  │  │  ├─ fribidi 1.0.17 [required: >=1.0.16,<2.0a0]
  │  │  │  └─ dependencies of fribidi displayed above
  │  │  ├─ libexpat 2.8.5 [required: >=2.8.1,<3.0a0]
  │  │  │  └─ dependencies of libexpat displayed above
  │  │  ├─ libfreetype 2.14.3 [required: >=2.14.3]
  │  │  │  └─ dependencies of libfreetype displayed above
  │  │  ├─ libfreetype6 2.14.3 [required: >=2.14.3]
  │  │  │  └─ dependencies of libfreetype6 displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libglib 2.90.0 [required: >=2.88.3,<3.0a0]
  │  │  │  └─ dependencies of libglib displayed above
  │  │  ├─ libharfbuzz 14.5.0 [required: >=14.4.0]
  │  │  │  └─ dependencies of libharfbuzz displayed above
  │  │  ├─ libpng 1.6.58 [required: >=1.6.58,<1.7.0a0]
  │  │  │  └─ dependencies of libpng displayed above
  │  │  └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │     └─ dependencies of libzlib displayed above
  │  ├─ pcre2 10.47 [required: >=10.47,<10.48.0a0]
  │  │  └─ dependencies of pcre2 displayed above
  │  ├─ readline 8.3 [required: >=8.3,<9.0a0]
  │  │  └─ dependencies of readline displayed above
  │  ├─ sed 4.10 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  └─ libgcc 16.2.0 [required: >=14]
  │  │     └─ dependencies of libgcc displayed above
  │  ├─ tk 8.6.13 [required: >=8.6.13,<8.7.0a0]
  │  │  └─ dependencies of tk displayed above
  │  ├─ tktable 2.10 [required: any]
  │  │  ├─ tk 8.6.13 [required: >=8.6.13,<8.7.0a0]
  │  │  │  └─ dependencies of tk displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  └─ xorg-libx11 1.8.13 [required: >=1.8.13,<2.0a0]
  │  │     └─ dependencies of xorg-libx11 displayed above
  │  ├─ tzdata 2026c [required: >=2024a]
  │  ├─ xorg-libice 1.1.2 [required: >=1.1.2,<2.0a0]
  │  │  └─ dependencies of xorg-libice displayed above
  │  ├─ xorg-libsm 1.2.6 [required: >=1.2.6,<2.0a0]
  │  │  └─ dependencies of xorg-libsm displayed above
  │  ├─ xorg-libx11 1.8.13 [required: >=1.8.13,<2.0a0]
  │  │  └─ dependencies of xorg-libx11 displayed above
  │  └─ xorg-libxt 1.3.1 [required: >=1.3.1,<2.0a0]
  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     ├─ libgcc 16.2.0 [required: >=15]
  │     │  └─ dependencies of libgcc displayed above
  │     ├─ xorg-libice 1.1.2 [required: >=1.1.2,<2.0a0]
  │     │  └─ dependencies of xorg-libice displayed above
  │     ├─ xorg-libsm 1.2.6 [required: >=1.2.6,<2.0a0]
  │     │  └─ dependencies of xorg-libsm displayed above
  │     └─ xorg-libx11 1.8.13 [required: >=1.8.13,<2.0a0]
  │        └─ dependencies of xorg-libx11 displayed above
  └─ r-bitops 1.1_0 [required: any]
     ├─ __glibc [required: >=2.17,<3.0.a0]
     ├─ libgcc 16.2.0 [required: >=14]
     │  └─ dependencies of libgcc displayed above
     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
        └─ dependencies of r-base displayed above
r-caret==7.0_1
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ libgcc 16.2.0 [required: >=14]
  │  └─ dependencies of libgcc displayed above
  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  └─ dependencies of r-base displayed above
  ├─ r-e1071 1.7_17 [required: any]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-class 7.3_24 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  └─ r-mass 7.3_66 [required: any]
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │     │  └─ dependencies of libgcc displayed above
  │  │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │        └─ dependencies of r-base displayed above
  │  └─ r-proxy 0.4_29 [required: any]
  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     ├─ libgcc 16.2.0 [required: >=14]
  │     │  └─ dependencies of libgcc displayed above
  │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │        └─ dependencies of r-base displayed above
  ├─ r-foreach 1.5.2 [required: any]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-codetools 0.2_20 [required: any]
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  └─ r-iterators 1.0.14 [required: any]
  │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │        └─ dependencies of r-base displayed above
  ├─ r-ggplot2 4.0.3 [required: any]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-glue 1.8.1 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-gtable 0.3.6 [required: >=0.3.6]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: any]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-glue 1.8.1 [required: any]
  │  │  │  └─ dependencies of r-glue displayed above
  │  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-cli 3.6.6 [required: >=3.4.0]
  │  │  │  │  └─ dependencies of r-cli displayed above
  │  │  │  ├─ r-glue 1.8.1 [required: any]
  │  │  │  │  └─ dependencies of r-glue displayed above
  │  │  │  └─ r-rlang 1.3.0 [required: >=1.0.6]
  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │     ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │     │  └─ dependencies of libstdcxx displayed above
  │  │  │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │        └─ dependencies of r-base displayed above
  │  │  └─ r-rlang 1.3.0 [required: any]
  │  │     └─ dependencies of r-rlang displayed above
  │  ├─ r-isoband 0.3.0 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: any]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-cpp11 0.5.5 [required: any]
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  └─ r-rlang 1.3.0 [required: any]
  │  │     └─ dependencies of r-rlang displayed above
  │  ├─ r-lifecycle 1.0.5 [required: >=1.0.1]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.1.0]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-s7 0.2.2 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-scales 1.4.0 [required: >=1.4.0]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-farver 2.1.2 [required: >=2.0.0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  ├─ r-labeling 0.4.3 [required: any]
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  ├─ r-munsell 0.5.1 [required: >=0.5]
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  └─ r-colorspace 2.1_3 [required: any]
  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │        └─ dependencies of r-base displayed above
  │  │  ├─ r-r6 2.6.1 [required: any]
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  ├─ r-rcolorbrewer 1.1_3 [required: any]
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  └─ r-viridislite 0.4.3 [required: any]
  │  │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │        └─ dependencies of r-base displayed above
  │  ├─ r-vctrs 0.7.3 [required: >=0.6.0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: >=3.4.0]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-glue 1.8.1 [required: any]
  │  │  │  └─ dependencies of r-glue displayed above
  │  │  ├─ r-lifecycle 1.0.5 [required: >=1.0.3]
  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  └─ r-rlang 1.3.0 [required: >=1.0.6]
  │  │     └─ dependencies of r-rlang displayed above
  │  └─ r-withr 3.0.3 [required: >=2.5.0]
  │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │        └─ dependencies of r-base displayed above
  ├─ r-lattice 0.23_1 [required: >=0.20]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     └─ dependencies of r-base displayed above
  ├─ r-modelmetrics 1.2.2.2 [required: >=1.2.2.2]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ _openmp_mutex 4.5 [required: >=4.5]
  │  │  └─ dependencies of _openmp_mutex displayed above
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-data.table 1.18.6.1 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ _openmp_mutex 4.5 [required: >=4.5]
  │  │  │  └─ dependencies of _openmp_mutex displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  └─ dependencies of libzlib displayed above
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  └─ r-rcpp 1.1.2 [required: any]
  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     ├─ libgcc 16.2.0 [required: >=14]
  │     │  └─ dependencies of libgcc displayed above
  │     ├─ libstdcxx 16.2.0 [required: >=14]
  │     │  └─ dependencies of libstdcxx displayed above
  │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │        └─ dependencies of r-base displayed above
  ├─ r-nlme 3.1_170 [required: any]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libgfortran 16.2.0 [required: any]
  │  │  └─ dependencies of libgfortran displayed above
  │  ├─ libgfortran5 16.2.0 [required: >=14.3.0]
  │  │  └─ dependencies of libgfortran5 displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  └─ r-lattice 0.23_1 [required: any]
  │     └─ dependencies of r-lattice displayed above
  ├─ r-plyr 1.8.9 [required: any]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  └─ r-rcpp 1.1.2 [required: >=0.11.0]
  │     └─ dependencies of r-rcpp displayed above
  ├─ r-proc 1.19.1 [required: any]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-plyr 1.8.9 [required: any]
  │  │  └─ dependencies of r-plyr displayed above
  │  └─ r-rcpp 1.1.2 [required: >=0.11.1]
  │     └─ dependencies of r-rcpp displayed above
  ├─ r-recipes 1.4.0 [required: >=0.1.10]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: any]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-clock 0.7.4 [required: >=0.6.1]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: >=3.6.4]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-cpp11 0.5.5 [required: >=0.5.2]
  │  │  │  └─ dependencies of r-cpp11 displayed above
  │  │  ├─ r-lifecycle 1.0.5 [required: >=1.0.4]
  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  ├─ r-rlang 1.3.0 [required: >=1.1.5]
  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  ├─ r-tzdb 0.5.0 [required: >=0.5.0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  └─ r-cpp11 0.5.5 [required: >=0.5.2]
  │  │  │     └─ dependencies of r-cpp11 displayed above
  │  │  └─ r-vctrs 0.7.3 [required: >=0.6.5]
  │  │     └─ dependencies of r-vctrs displayed above
  │  ├─ r-dplyr 1.2.1 [required: >=1.1.0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-ellipsis 0.3.3 [required: any]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  └─ r-rlang 1.3.0 [required: >=0.3.0]
  │  │  │     └─ dependencies of r-rlang displayed above
  │  │  ├─ r-generics 0.1.4 [required: any]
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  ├─ r-glue 1.8.1 [required: >=1.3.2]
  │  │  │  └─ dependencies of r-glue displayed above
  │  │  ├─ r-lifecycle 1.0.5 [required: >=1.0.0]
  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  ├─ r-magrittr 2.0.5 [required: >=1.5]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  ├─ r-pillar 1.11.1 [required: >=1.5.1]
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-cli 3.6.6 [required: any]
  │  │  │  │  └─ dependencies of r-cli displayed above
  │  │  │  ├─ r-crayon 1.5.3 [required: >=1.3.4]
  │  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │     └─ dependencies of r-base displayed above
  │  │  │  ├─ r-ellipsis 0.3.3 [required: any]
  │  │  │  │  └─ dependencies of r-ellipsis displayed above
  │  │  │  ├─ r-fansi 1.0.7 [required: any]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │     └─ dependencies of r-base displayed above
  │  │  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  │  ├─ r-rlang 1.3.0 [required: >=0.3.0]
  │  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  │  ├─ r-utf8 1.2.6 [required: >=1.1.0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │     └─ dependencies of r-base displayed above
  │  │  │  └─ r-vctrs 0.7.3 [required: >=0.2.0]
  │  │  │     └─ dependencies of r-vctrs displayed above
  │  │  ├─ r-r6 2.6.1 [required: any]
  │  │  │  └─ dependencies of r-r6 displayed above
  │  │  ├─ r-rlang 1.3.0 [required: >=0.4.10]
  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  ├─ r-tibble 3.3.1 [required: >=2.1.3]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-fansi 1.0.7 [required: >=0.4.0]
  │  │  │  │  └─ dependencies of r-fansi displayed above
  │  │  │  ├─ r-lifecycle 1.0.5 [required: >=1.0.0]
  │  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  │  ├─ r-magrittr 2.0.5 [required: any]
  │  │  │  │  └─ dependencies of r-magrittr displayed above
  │  │  │  ├─ r-pillar 1.11.1 [required: >=1.8.1]
  │  │  │  │  └─ dependencies of r-pillar displayed above
  │  │  │  ├─ r-pkgconfig 2.0.3 [required: any]
  │  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │     └─ dependencies of r-base displayed above
  │  │  │  ├─ r-rlang 1.3.0 [required: >=1.0.2]
  │  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  │  └─ r-vctrs 0.7.3 [required: >=0.4.2]
  │  │  │     └─ dependencies of r-vctrs displayed above
  │  │  ├─ r-tidyselect 1.2.1 [required: >=1.1.0]
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-cli 3.6.6 [required: >=3.3.0]
  │  │  │  │  └─ dependencies of r-cli displayed above
  │  │  │  ├─ r-glue 1.8.1 [required: >=1.3.0]
  │  │  │  │  └─ dependencies of r-glue displayed above
  │  │  │  ├─ r-lifecycle 1.0.5 [required: >=1.0.3]
  │  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  │  ├─ r-rlang 1.3.0 [required: >=1.0.4]
  │  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  │  ├─ r-vctrs 0.7.3 [required: >=0.5.2]
  │  │  │  │  └─ dependencies of r-vctrs displayed above
  │  │  │  └─ r-withr 3.0.3 [required: any]
  │  │  │     └─ dependencies of r-withr displayed above
  │  │  └─ r-vctrs 0.7.3 [required: >=0.3.5]
  │  │     └─ dependencies of r-vctrs displayed above
  │  ├─ r-generics 0.1.4 [required: >=0.1.2]
  │  │  └─ dependencies of r-generics displayed above
  │  ├─ r-glue 1.8.1 [required: any]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-gower 1.0.2 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-hardhat 1.4.3 [required: >=1.4.1]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: >=3.6.0]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-glue 1.8.1 [required: >=1.6.2]
  │  │  │  └─ dependencies of r-glue displayed above
  │  │  ├─ r-rlang 1.3.0 [required: >=1.1.0]
  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  ├─ r-sparsevctrs 0.3.6 [required: >=0.2.0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-cli 3.6.6 [required: >=3.4.0]
  │  │  │  │  └─ dependencies of r-cli displayed above
  │  │  │  ├─ r-rlang 1.3.0 [required: >=1.1.0]
  │  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  │  └─ r-vctrs 0.7.3 [required: any]
  │  │  │     └─ dependencies of r-vctrs displayed above
  │  │  ├─ r-tibble 3.3.1 [required: >=3.2.1]
  │  │  │  └─ dependencies of r-tibble displayed above
  │  │  └─ r-vctrs 0.7.3 [required: >=0.6.0]
  │  │     └─ dependencies of r-vctrs displayed above
  │  ├─ r-ipred 0.9_15 [required: >=0.9_12]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-class 7.3_24 [required: any]
  │  │  │  └─ dependencies of r-class displayed above
  │  │  ├─ r-mass 7.3_66 [required: any]
  │  │  │  └─ dependencies of r-mass displayed above
  │  │  ├─ r-nnet 7.3_21 [required: any]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  └─ r-mass 7.3_66 [required: any]
  │  │  │     └─ dependencies of r-mass displayed above
  │  │  ├─ r-prodlim 2026.03.11 [required: any]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-data.table 1.18.6.1 [required: any]
  │  │  │  │  └─ dependencies of r-data.table displayed above
  │  │  │  ├─ r-diagram 1.6.5 [required: any]
  │  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  │  └─ r-shape 1.4.6.1 [required: any]
  │  │  │  │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │        └─ dependencies of r-base displayed above
  │  │  │  ├─ r-ggplot2 4.0.3 [required: any]
  │  │  │  │  └─ dependencies of r-ggplot2 displayed above
  │  │  │  ├─ r-kernsmooth 2.23_27 [required: any]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  │  │  └─ dependencies of libblas displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libgfortran 16.2.0 [required: any]
  │  │  │  │  │  └─ dependencies of libgfortran displayed above
  │  │  │  │  ├─ libgfortran5 16.2.0 [required: >=15.3.0]
  │  │  │  │  │  └─ dependencies of libgfortran5 displayed above
  │  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │     └─ dependencies of r-base displayed above
  │  │  │  ├─ r-lava 1.9.3 [required: any]
  │  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  │  ├─ r-cli 3.6.6 [required: any]
  │  │  │  │  │  └─ dependencies of r-cli displayed above
  │  │  │  │  ├─ r-future.apply 1.20.2 [required: any]
  │  │  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  │  │  ├─ r-future 1.76.0 [required: >=1.28.0]
  │  │  │  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  │  │  │  ├─ r-digest 0.6.39 [required: any]
  │  │  │  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │  │  │     └─ dependencies of r-base displayed above
  │  │  │  │  │  │  ├─ r-globals 0.19.1 [required: >=0.18.0]
  │  │  │  │  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  │  │  │  │  └─ r-codetools 0.2_20 [required: any]
  │  │  │  │  │  │  │     └─ dependencies of r-codetools displayed above
  │  │  │  │  │  │  ├─ r-listenv 1.0.0 [required: >=0.8.0]
  │  │  │  │  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │  │  │     └─ dependencies of r-base displayed above
  │  │  │  │  │  │  └─ r-parallelly 1.48.0 [required: >=1.44.0]
  │  │  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │  │  │  │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │  │        └─ dependencies of r-base displayed above
  │  │  │  │  │  └─ r-globals 0.19.1 [required: >=0.16.1]
  │  │  │  │  │     └─ dependencies of r-globals displayed above
  │  │  │  │  ├─ r-numderiv 2016.8_1.1 [required: any]
  │  │  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │     └─ dependencies of r-base displayed above
  │  │  │  │  ├─ r-progressr 1.0.0 [required: any]
  │  │  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  │  │  └─ r-digest 0.6.39 [required: any]
  │  │  │  │  │     └─ dependencies of r-digest displayed above
  │  │  │  │  ├─ r-squarem 2026.1 [required: any]
  │  │  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │     └─ dependencies of r-base displayed above
  │  │  │  │  └─ r-survival 3.8_12 [required: any]
  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │     ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │  │     ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │     │  └─ dependencies of r-base displayed above
  │  │  │  │     └─ r-matrix 1.7_6 [required: any]
  │  │  │  │        ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │        ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  │        │  └─ dependencies of libblas displayed above
  │  │  │  │        ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │        │  └─ dependencies of libgcc displayed above
  │  │  │  │        ├─ liblapack 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  │        │  └─ dependencies of liblapack displayed above
  │  │  │  │        ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │        │  └─ dependencies of r-base displayed above
  │  │  │  │        └─ r-lattice 0.23_1 [required: any]
  │  │  │  │           └─ dependencies of r-lattice displayed above
  │  │  │  ├─ r-rcpp 1.1.2 [required: >=0.11.5]
  │  │  │  │  └─ dependencies of r-rcpp displayed above
  │  │  │  ├─ r-rlang 1.3.0 [required: any]
  │  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  │  └─ r-survival 3.8_12 [required: any]
  │  │  │     └─ dependencies of r-survival displayed above
  │  │  ├─ r-rpart 4.1.27 [required: >=3.1_8]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  └─ r-survival 3.8_12 [required: any]
  │  │     └─ dependencies of r-survival displayed above
  │  ├─ r-lifecycle 1.0.5 [required: >=1.0.3]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-lubridate 1.9.5 [required: >=1.8.0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-generics 0.1.4 [required: any]
  │  │  │  └─ dependencies of r-generics displayed above
  │  │  └─ r-timechange 0.4.0 [required: >=0.4.0]
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │     │  └─ dependencies of libgcc displayed above
  │  │     ├─ libstdcxx 16.2.0 [required: >=14]
  │  │     │  └─ dependencies of libstdcxx displayed above
  │  │     ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     │  └─ dependencies of r-base displayed above
  │  │     └─ r-cpp11 0.5.5 [required: >=0.2.7]
  │  │        └─ dependencies of r-cpp11 displayed above
  │  ├─ r-magrittr 2.0.5 [required: any]
  │  │  └─ dependencies of r-magrittr displayed above
  │  ├─ r-matrix 1.7_6 [required: any]
  │  │  └─ dependencies of r-matrix displayed above
  │  ├─ r-purrr 1.2.2 [required: >=1.0.0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: >=3.4]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-lifecycle 1.0.5 [required: >=1.0.3]
  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  ├─ r-magrittr 2.0.5 [required: >=1.5]
  │  │  │  └─ dependencies of r-magrittr displayed above
  │  │  ├─ r-rlang 1.3.0 [required: >=0.4.10]
  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  └─ r-vctrs 0.7.3 [required: >=0.5]
  │  │     └─ dependencies of r-vctrs displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.1.0]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-sparsevctrs 0.3.6 [required: >=0.3.0]
  │  │  └─ dependencies of r-sparsevctrs displayed above
  │  ├─ r-tibble 3.3.1 [required: any]
  │  │  └─ dependencies of r-tibble displayed above
  │  ├─ r-tidyr 1.3.2 [required: >=1.0.0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: >=3.4.1]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-dplyr 1.2.1 [required: >=1.0.10]
  │  │  │  └─ dependencies of r-dplyr displayed above
  │  │  ├─ r-glue 1.8.1 [required: any]
  │  │  │  └─ dependencies of r-glue displayed above
  │  │  ├─ r-lifecycle 1.0.5 [required: >=1.0.3]
  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  ├─ r-magrittr 2.0.5 [required: any]
  │  │  │  └─ dependencies of r-magrittr displayed above
  │  │  ├─ r-purrr 1.2.2 [required: >=1.0.1]
  │  │  │  └─ dependencies of r-purrr displayed above
  │  │  ├─ r-rlang 1.3.0 [required: >=1.0.4]
  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  ├─ r-stringr 1.6.0 [required: >=1.5.0]
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-cli 3.6.6 [required: any]
  │  │  │  │  └─ dependencies of r-cli displayed above
  │  │  │  ├─ r-glue 1.8.1 [required: >=1.6.1]
  │  │  │  │  └─ dependencies of r-glue displayed above
  │  │  │  ├─ r-lifecycle 1.0.5 [required: >=1.0.3]
  │  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  │  ├─ r-magrittr 2.0.5 [required: any]
  │  │  │  │  └─ dependencies of r-magrittr displayed above
  │  │  │  ├─ r-rlang 1.3.0 [required: >=1.0.0]
  │  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  │  ├─ r-stringi 1.8.9 [required: >=1.5.3]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ icu 78.3 [required: >=78.3,<79.0a0]
  │  │  │  │  │  └─ dependencies of icu displayed above
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │     └─ dependencies of r-base displayed above
  │  │  │  └─ r-vctrs 0.7.3 [required: any]
  │  │  │     └─ dependencies of r-vctrs displayed above
  │  │  ├─ r-tibble 3.3.1 [required: >=2.1.1]
  │  │  │  └─ dependencies of r-tibble displayed above
  │  │  ├─ r-tidyselect 1.2.1 [required: >=1.2.0]
  │  │  │  └─ dependencies of r-tidyselect displayed above
  │  │  └─ r-vctrs 0.7.3 [required: >=0.5.2]
  │  │     └─ dependencies of r-vctrs displayed above
  │  ├─ r-tidyselect 1.2.1 [required: >=1.2.0]
  │  │  └─ dependencies of r-tidyselect displayed above
  │  ├─ r-timedate 4052.112 [required: any]
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-vctrs 0.7.3 [required: >=0.5.0]
  │  │  └─ dependencies of r-vctrs displayed above
  │  └─ r-withr 3.0.3 [required: any]
  │     └─ dependencies of r-withr displayed above
  ├─ r-reshape2 1.4.5 [required: any]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-plyr 1.8.9 [required: >=1.8.1]
  │  │  └─ dependencies of r-plyr displayed above
  │  ├─ r-rcpp 1.1.2 [required: any]
  │  │  └─ dependencies of r-rcpp displayed above
  │  └─ r-stringr 1.6.0 [required: any]
  │     └─ dependencies of r-stringr displayed above
  └─ r-withr 3.0.3 [required: >=2.0.0]
     └─ dependencies of r-withr displayed above
r-rodbc==1.3_26.3
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ libgcc 16.2.0 [required: >=15]
  │  └─ dependencies of libgcc displayed above
  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  └─ dependencies of r-base displayed above
  └─ unixodbc 2.3.14 [required: >=2.3.14,<2.4.0a0]
     ├─ __glibc [required: >=2.17,<3.0.a0]
     ├─ libgcc 16.2.0 [required: >=14]
     │  └─ dependencies of libgcc displayed above
     ├─ libstdcxx 16.2.0 [required: >=14]
     │  └─ dependencies of libstdcxx displayed above
     ├─ libedit 3.1.20250104 [required: >=3.1.20250104,<3.2.0a0]
     │  └─ dependencies of libedit displayed above
     └─ libiconv 1.18 [required: >=1.18,<2.0a0]
        └─ dependencies of libiconv displayed above
r-randomforest==4.7_1.2
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ libgcc 16.2.0 [required: >=14]
  │  └─ dependencies of libgcc displayed above
  ├─ libgfortran 16.2.0 [required: any]
  │  └─ dependencies of libgfortran displayed above
  ├─ libgfortran5 16.2.0 [required: >=14.3.0]
  │  └─ dependencies of libgfortran5 displayed above
  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
     └─ dependencies of r-base displayed above
r-devtools==2.5.2
  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  └─ dependencies of r-base displayed above
  ├─ r-cli 3.6.6 [required: >=3.6.6]
  │  └─ dependencies of r-cli displayed above
  ├─ r-desc 1.4.3 [required: >=1.4.3]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: any]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-r6 2.6.1 [required: any]
  │  │  └─ dependencies of r-r6 displayed above
  │  └─ r-rprojroot 2.1.1 [required: any]
  │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │        └─ dependencies of r-base displayed above
  ├─ r-ellipsis 0.3.3 [required: >=0.3.3]
  │  └─ dependencies of r-ellipsis displayed above
  ├─ r-fs 2.1.0 [required: >=2.0.1]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ libuv 1.52.1 [required: >=1.51.0,<2.0a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ __glibc [required: >=2.17,<3.0.a0]
  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     └─ dependencies of r-base displayed above
  ├─ r-lifecycle 1.0.5 [required: >=1.0.5]
  │  └─ dependencies of r-lifecycle displayed above
  ├─ r-memoise 2.0.1 [required: >=2.0.1]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cachem 1.1.0 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-fastmap 1.2.0 [required: any]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  └─ r-rlang 1.3.0 [required: any]
  │  │     └─ dependencies of r-rlang displayed above
  │  └─ r-rlang 1.3.0 [required: >=0.4.10]
  │     └─ dependencies of r-rlang displayed above
  ├─ r-miniui 0.1.2 [required: >=0.1.2]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-htmltools 0.5.9 [required: >=0.3]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-base64enc 0.1_6 [required: any]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  ├─ r-digest 0.6.39 [required: any]
  │  │  │  └─ dependencies of r-digest displayed above
  │  │  ├─ r-ellipsis 0.3.3 [required: any]
  │  │  │  └─ dependencies of r-ellipsis displayed above
  │  │  ├─ r-fastmap 1.2.0 [required: >=1.1.0]
  │  │  │  └─ dependencies of r-fastmap displayed above
  │  │  └─ r-rlang 1.3.0 [required: >=0.4.10]
  │  │     └─ dependencies of r-rlang displayed above
  │  └─ r-shiny 1.14.0 [required: >=0.13]
  │     ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │  └─ dependencies of r-base displayed above
  │     ├─ r-bslib 0.12.0 [required: >=0.6.0]
  │     │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │  │  └─ dependencies of r-base displayed above
  │     │  ├─ r-base64enc 0.1_6 [required: any]
  │     │  │  └─ dependencies of r-base64enc displayed above
  │     │  ├─ r-cachem 1.1.0 [required: any]
  │     │  │  └─ dependencies of r-cachem displayed above
  │     │  ├─ r-htmltools 0.5.9 [required: >=0.5.7]
  │     │  │  └─ dependencies of r-htmltools displayed above
  │     │  ├─ r-jquerylib 0.1.4 [required: >=0.1.3]
  │     │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │  │  │  └─ dependencies of r-base displayed above
  │     │  │  └─ r-htmltools 0.5.9 [required: any]
  │     │  │     └─ dependencies of r-htmltools displayed above
  │     │  ├─ r-jsonlite 2.0.0 [required: any]
  │     │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  │  ├─ libgcc 16.2.0 [required: >=14]
  │     │  │  │  └─ dependencies of libgcc displayed above
  │     │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │  │     └─ dependencies of r-base displayed above
  │     │  ├─ r-lifecycle 1.0.5 [required: any]
  │     │  │  └─ dependencies of r-lifecycle displayed above
  │     │  ├─ r-memoise 2.0.1 [required: >=2.0.1]
  │     │  │  └─ dependencies of r-memoise displayed above
  │     │  ├─ r-mime 0.13 [required: any]
  │     │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  │  ├─ libgcc 16.2.0 [required: >=14]
  │     │  │  │  └─ dependencies of libgcc displayed above
  │     │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │  │     └─ dependencies of r-base displayed above
  │     │  ├─ r-rlang 1.3.0 [required: any]
  │     │  │  └─ dependencies of r-rlang displayed above
  │     │  └─ r-sass 0.4.10 [required: >=0.4.0]
  │     │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │     ├─ libgcc 16.2.0 [required: >=14]
  │     │     │  └─ dependencies of libgcc displayed above
  │     │     ├─ libstdcxx 16.2.0 [required: >=14]
  │     │     │  └─ dependencies of libstdcxx displayed above
  │     │     ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │     │  └─ dependencies of r-base displayed above
  │     │     ├─ r-digest 0.6.39 [required: any]
  │     │     │  └─ dependencies of r-digest displayed above
  │     │     ├─ r-fs 2.1.0 [required: any]
  │     │     │  └─ dependencies of r-fs displayed above
  │     │     ├─ r-htmltools 0.5.9 [required: any]
  │     │     │  └─ dependencies of r-htmltools displayed above
  │     │     ├─ r-r6 2.6.1 [required: any]
  │     │     │  └─ dependencies of r-r6 displayed above
  │     │     ├─ r-rappdirs 0.3.4 [required: any]
  │     │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │     │  ├─ libgcc 16.2.0 [required: >=14]
  │     │     │  │  └─ dependencies of libgcc displayed above
  │     │     │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │     │     └─ dependencies of r-base displayed above
  │     │     └─ r-rlang 1.3.0 [required: any]
  │     │        └─ dependencies of r-rlang displayed above
  │     ├─ r-cachem 1.1.0 [required: >=1.1.0]
  │     │  └─ dependencies of r-cachem displayed above
  │     ├─ r-commonmark 2.0.0 [required: >=1.7]
  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  ├─ libgcc 16.2.0 [required: >=14]
  │     │  │  └─ dependencies of libgcc displayed above
  │     │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │     └─ dependencies of r-base displayed above
  │     ├─ r-crayon 1.5.3 [required: any]
  │     │  └─ dependencies of r-crayon displayed above
  │     ├─ r-fastmap 1.2.0 [required: >=1.1.1]
  │     │  └─ dependencies of r-fastmap displayed above
  │     ├─ r-fontawesome 0.5.3 [required: >=0.4.0]
  │     │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │  │  └─ dependencies of r-base displayed above
  │     │  ├─ r-htmltools 0.5.9 [required: >=0.5.1.1]
  │     │  │  └─ dependencies of r-htmltools displayed above
  │     │  └─ r-rlang 1.3.0 [required: >=0.4.10]
  │     │     └─ dependencies of r-rlang displayed above
  │     ├─ r-glue 1.8.1 [required: >=1.3.2]
  │     │  └─ dependencies of r-glue displayed above
  │     ├─ r-htmltools 0.5.9 [required: >=0.5.4]
  │     │  └─ dependencies of r-htmltools displayed above
  │     ├─ r-httpuv 1.6.17 [required: >=1.5.2]
  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  ├─ libgcc 16.2.0 [required: >=14]
  │     │  │  └─ dependencies of libgcc displayed above
  │     │  ├─ libstdcxx 16.2.0 [required: >=14]
  │     │  │  └─ dependencies of libstdcxx displayed above
  │     │  ├─ libuv 1.52.1 [required: >=1.51.0,<2.0a0]
  │     │  │  └─ dependencies of libuv displayed above
  │     │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │     │  │  └─ dependencies of libzlib displayed above
  │     │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │  │  └─ dependencies of r-base displayed above
  │     │  ├─ r-later 1.4.8 [required: >=0.8.0]
  │     │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  │  ├─ libgcc 16.2.0 [required: >=14]
  │     │  │  │  └─ dependencies of libgcc displayed above
  │     │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │     │  │  │  └─ dependencies of libstdcxx displayed above
  │     │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │  │  │  └─ dependencies of r-base displayed above
  │     │  │  ├─ r-rcpp 1.1.2 [required: >=0.12.9]
  │     │  │  │  └─ dependencies of r-rcpp displayed above
  │     │  │  └─ r-rlang 1.3.0 [required: any]
  │     │  │     └─ dependencies of r-rlang displayed above
  │     │  ├─ r-promises 1.5.0 [required: any]
  │     │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │  │  │  └─ dependencies of r-base displayed above
  │     │  │  ├─ r-fastmap 1.2.0 [required: >=1.1.0]
  │     │  │  │  └─ dependencies of r-fastmap displayed above
  │     │  │  ├─ r-later 1.4.8 [required: any]
  │     │  │  │  └─ dependencies of r-later displayed above
  │     │  │  ├─ r-lifecycle 1.0.5 [required: any]
  │     │  │  │  └─ dependencies of r-lifecycle displayed above
  │     │  │  ├─ r-magrittr 2.0.5 [required: >=1.5]
  │     │  │  │  └─ dependencies of r-magrittr displayed above
  │     │  │  ├─ r-otel 0.2.0 [required: >=0.2.0]
  │     │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │  │  │     └─ dependencies of r-base displayed above
  │     │  │  ├─ r-r6 2.6.1 [required: any]
  │     │  │  │  └─ dependencies of r-r6 displayed above
  │     │  │  └─ r-rlang 1.3.0 [required: any]
  │     │  │     └─ dependencies of r-rlang displayed above
  │     │  ├─ r-r6 2.6.1 [required: any]
  │     │  │  └─ dependencies of r-r6 displayed above
  │     │  └─ r-rcpp 1.1.2 [required: >=1.0.7]
  │     │     └─ dependencies of r-rcpp displayed above
  │     ├─ r-jsonlite 2.0.0 [required: >=0.9.16]
  │     │  └─ dependencies of r-jsonlite displayed above
  │     ├─ r-later 1.4.8 [required: >=1.0.0]
  │     │  └─ dependencies of r-later displayed above
  │     ├─ r-lifecycle 1.0.5 [required: >=0.2.0]
  │     │  └─ dependencies of r-lifecycle displayed above
  │     ├─ r-mime 0.13 [required: >=0.3]
  │     │  └─ dependencies of r-mime displayed above
  │     ├─ r-promises 1.5.0 [required: >=1.1.0]
  │     │  └─ dependencies of r-promises displayed above
  │     ├─ r-r6 2.6.1 [required: >=2.0]
  │     │  └─ dependencies of r-r6 displayed above
  │     ├─ r-rlang 1.3.0 [required: >=0.4.10]
  │     │  └─ dependencies of r-rlang displayed above
  │     ├─ r-sourcetools 0.1.7_2 [required: any]
  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │     │  ├─ libgcc 16.2.0 [required: >=14]
  │     │  │  └─ dependencies of libgcc displayed above
  │     │  ├─ libstdcxx 16.2.0 [required: >=14]
  │     │  │  └─ dependencies of libstdcxx displayed above
  │     │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │     └─ dependencies of r-base displayed above
  │     ├─ r-withr 3.0.3 [required: any]
  │     │  └─ dependencies of r-withr displayed above
  │     └─ r-xtable 1.8_8 [required: any]
  │        └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │           └─ dependencies of r-base displayed above
  ├─ r-pak 0.11.1 [required: >=0.9.3]
  │  ├─ r-assertthat 0.2.1 [required: any]
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-base64enc 0.1_6 [required: any]
  │  │  └─ dependencies of r-base64enc displayed above
  │  ├─ r-callr 3.7.6 [required: >=3.0.0.9002]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-processx 3.9.0 [required: >=3.4.0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-ps 1.9.3 [required: >=1.2.0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │     └─ dependencies of r-base displayed above
  │  │  │  └─ r-r6 2.6.1 [required: any]
  │  │  │     └─ dependencies of r-r6 displayed above
  │  │  └─ r-r6 2.6.1 [required: any]
  │  │     └─ dependencies of r-r6 displayed above
  │  ├─ r-cli 3.6.6 [required: >=1.0.0]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-cliapp 0.1.2 [required: >=0.0.0.9002]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: any]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-crayon 1.5.3 [required: any]
  │  │  │  └─ dependencies of r-crayon displayed above
  │  │  ├─ r-fansi 1.0.7 [required: any]
  │  │  │  └─ dependencies of r-fansi displayed above
  │  │  ├─ r-glue 1.8.1 [required: >=1.3.0]
  │  │  │  └─ dependencies of r-glue displayed above
  │  │  ├─ r-prettycode 1.1.0 [required: any]
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-crayon 1.5.3 [required: any]
  │  │  │  │  └─ dependencies of r-crayon displayed above
  │  │  │  └─ r-withr 3.0.3 [required: any]
  │  │  │     └─ dependencies of r-withr displayed above
  │  │  ├─ r-progress 1.2.3 [required: >=1.2.0]
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-crayon 1.5.3 [required: any]
  │  │  │  │  └─ dependencies of r-crayon displayed above
  │  │  │  ├─ r-hms 1.1.4 [required: any]
  │  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  │  ├─ r-ellipsis 0.3.3 [required: any]
  │  │  │  │  │  └─ dependencies of r-ellipsis displayed above
  │  │  │  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  │  │  ├─ r-pkgconfig 2.0.3 [required: any]
  │  │  │  │  │  └─ dependencies of r-pkgconfig displayed above
  │  │  │  │  ├─ r-rlang 1.3.0 [required: any]
  │  │  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  │  │  └─ r-vctrs 0.7.3 [required: >=0.2.1]
  │  │  │  │     └─ dependencies of r-vctrs displayed above
  │  │  │  ├─ r-prettyunits 1.2.0 [required: any]
  │  │  │  │  ├─ r-assertthat 0.2.1 [required: any]
  │  │  │  │  │  └─ dependencies of r-assertthat displayed above
  │  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  │  └─ r-magrittr 2.0.5 [required: any]
  │  │  │  │     └─ dependencies of r-magrittr displayed above
  │  │  │  └─ r-r6 2.6.1 [required: any]
  │  │  │     └─ dependencies of r-r6 displayed above
  │  │  ├─ r-r6 2.6.1 [required: any]
  │  │  │  └─ dependencies of r-r6 displayed above
  │  │  ├─ r-selectr 0.6_0 [required: any]
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  └─ r-r6 2.6.1 [required: any]
  │  │  │     └─ dependencies of r-r6 displayed above
  │  │  ├─ r-withr 3.0.3 [required: any]
  │  │  │  └─ dependencies of r-withr displayed above
  │  │  └─ r-xml2 1.6.0 [required: any]
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │     │  └─ dependencies of libgcc displayed above
  │  │     ├─ liblzma 5.8.3 [required: >=5.8.3,<6.0a0]
  │  │     │  └─ dependencies of liblzma displayed above
  │  │     ├─ libstdcxx 16.2.0 [required: >=14]
  │  │     │  └─ dependencies of libstdcxx displayed above
  │  │     ├─ libxml2 2.15.4 [required: any]
  │  │     │  └─ dependencies of libxml2 displayed above
  │  │     ├─ libxml2-16 2.15.4 [required: >=2.14.6]
  │  │     │  └─ dependencies of libxml2-16 displayed above
  │  │     ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │     │  └─ dependencies of libzlib displayed above
  │  │     ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     │  └─ dependencies of r-base displayed above
  │  │     ├─ r-cli 3.6.6 [required: any]
  │  │     │  └─ dependencies of r-cli displayed above
  │  │     └─ r-rlang 1.3.0 [required: >=1.1.0]
  │  │        └─ dependencies of r-rlang displayed above
  │  ├─ r-crayon 1.5.3 [required: >=1.3.4]
  │  │  └─ dependencies of r-crayon displayed above
  │  ├─ r-curl 8.0.0 [required: >=3.2]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libcurl 8.22.0 [required: >=8.21.0,<9.0a0]
  │  │  │  └─ dependencies of libcurl displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-desc 1.4.3 [required: >=1.2.0]
  │  │  └─ dependencies of r-desc displayed above
  │  ├─ r-filelock 1.0.3 [required: >=1.0.2]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-glue 1.8.1 [required: >=1.3.0]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-jsonlite 2.0.0 [required: any]
  │  │  └─ dependencies of r-jsonlite displayed above
  │  ├─ r-lpsolve 5.6.23 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-pkgbuild 1.4.8 [required: >=1.0.2]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-callr 3.7.6 [required: >=3.2.0]
  │  │  │  └─ dependencies of r-callr displayed above
  │  │  ├─ r-cli 3.6.6 [required: any]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-crayon 1.5.3 [required: any]
  │  │  │  └─ dependencies of r-crayon displayed above
  │  │  ├─ r-desc 1.4.3 [required: any]
  │  │  │  └─ dependencies of r-desc displayed above
  │  │  ├─ r-prettyunits 1.2.0 [required: any]
  │  │  │  └─ dependencies of r-prettyunits displayed above
  │  │  ├─ r-r6 2.6.1 [required: any]
  │  │  │  └─ dependencies of r-r6 displayed above
  │  │  ├─ r-rprojroot 2.1.1 [required: any]
  │  │  │  └─ dependencies of r-rprojroot displayed above
  │  │  └─ r-withr 3.0.3 [required: >=2.1.2]
  │  │     └─ dependencies of r-withr displayed above
  │  ├─ r-pkgcache 2.2.4 [required: >=1.0.3]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-callr 3.7.6 [required: >=2.0.4.9000]
  │  │  │  └─ dependencies of r-callr displayed above
  │  │  ├─ r-cli 3.6.6 [required: >=3.2.0]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-curl 8.0.0 [required: >=3.2]
  │  │  │  └─ dependencies of r-curl displayed above
  │  │  ├─ r-filelock 1.0.3 [required: any]
  │  │  │  └─ dependencies of r-filelock displayed above
  │  │  ├─ r-jsonlite 2.0.0 [required: any]
  │  │  │  └─ dependencies of r-jsonlite displayed above
  │  │  ├─ r-prettyunits 1.2.0 [required: any]
  │  │  │  └─ dependencies of r-prettyunits displayed above
  │  │  ├─ r-processx 3.9.0 [required: >=3.3.0.9001]
  │  │  │  └─ dependencies of r-processx displayed above
  │  │  ├─ r-r6 2.6.1 [required: any]
  │  │  │  └─ dependencies of r-r6 displayed above
  │  │  └─ r-rappdirs 0.3.4 [required: any]
  │  │     └─ dependencies of r-rappdirs displayed above
  │  ├─ r-prettyunits 1.2.0 [required: any]
  │  │  └─ dependencies of r-prettyunits displayed above
  │  ├─ r-processx 3.9.0 [required: >=3.2.1]
  │  │  └─ dependencies of r-processx displayed above
  │  ├─ r-ps 1.9.3 [required: >=1.3.0]
  │  │  └─ dependencies of r-ps displayed above
  │  ├─ r-r6 2.6.1 [required: any]
  │  │  └─ dependencies of r-r6 displayed above
  │  ├─ r-rematch2 2.1.2 [required: any]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  └─ r-tibble 3.3.1 [required: any]
  │  │     └─ dependencies of r-tibble displayed above
  │  ├─ r-rprojroot 2.1.1 [required: >=1.3.2]
  │  │  └─ dependencies of r-rprojroot displayed above
  │  └─ r-tibble 3.3.1 [required: any]
  │     └─ dependencies of r-tibble displayed above
  ├─ r-pkgbuild 1.4.8 [required: >=1.4.8]
  │  └─ dependencies of r-pkgbuild displayed above
  ├─ r-pkgdown 2.2.1 [required: >=2.2.0]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-bslib 0.12.0 [required: >=0.5.1]
  │  │  └─ dependencies of r-bslib displayed above
  │  ├─ r-callr 3.7.6 [required: >=3.7.3]
  │  │  └─ dependencies of r-callr displayed above
  │  ├─ r-cli 3.6.6 [required: >=3.6.1]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-desc 1.4.3 [required: >=1.4.0]
  │  │  └─ dependencies of r-desc displayed above
  │  ├─ r-downlit 0.4.5 [required: >=0.4.4]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-brio 1.1.5 [required: any]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  ├─ r-desc 1.4.3 [required: any]
  │  │  │  └─ dependencies of r-desc displayed above
  │  │  ├─ r-digest 0.6.39 [required: any]
  │  │  │  └─ dependencies of r-digest displayed above
  │  │  ├─ r-evaluate 1.0.5 [required: any]
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  ├─ r-fansi 1.0.7 [required: any]
  │  │  │  └─ dependencies of r-fansi displayed above
  │  │  ├─ r-memoise 2.0.1 [required: any]
  │  │  │  └─ dependencies of r-memoise displayed above
  │  │  ├─ r-rlang 1.3.0 [required: any]
  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  ├─ r-vctrs 0.7.3 [required: any]
  │  │  │  └─ dependencies of r-vctrs displayed above
  │  │  ├─ r-withr 3.0.3 [required: any]
  │  │  │  └─ dependencies of r-withr displayed above
  │  │  └─ r-yaml 2.3.12 [required: any]
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │     │  └─ dependencies of libgcc displayed above
  │  │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │        └─ dependencies of r-base displayed above
  │  ├─ r-fontawesome 0.5.3 [required: any]
  │  │  └─ dependencies of r-fontawesome displayed above
  │  ├─ r-fs 2.1.0 [required: >=1.4.0]
  │  │  └─ dependencies of r-fs displayed above
  │  ├─ r-httr2 1.3.0 [required: >=1.0.2]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: >=3.0.0]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-curl 8.0.0 [required: >=5.1.0]
  │  │  │  └─ dependencies of r-curl displayed above
  │  │  ├─ r-glue 1.8.1 [required: any]
  │  │  │  └─ dependencies of r-glue displayed above
  │  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  ├─ r-magrittr 2.0.5 [required: any]
  │  │  │  └─ dependencies of r-magrittr displayed above
  │  │  ├─ r-openssl 2.4.2 [required: any]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ openssl 3.6.4 [required: >=3.5.6,<4.0a0]
  │  │  │  │  └─ dependencies of openssl displayed above
  │  │  │  ├─ r-askpass 1.2.1 [required: any]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  │  └─ r-sys 3.4.3 [required: >=2.1]
  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │  │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │        └─ dependencies of r-base displayed above
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  ├─ r-r6 2.6.1 [required: any]
  │  │  │  └─ dependencies of r-r6 displayed above
  │  │  ├─ r-rappdirs 0.3.4 [required: any]
  │  │  │  └─ dependencies of r-rappdirs displayed above
  │  │  ├─ r-rlang 1.3.0 [required: >=1.1.0]
  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  ├─ r-vctrs 0.7.3 [required: >=0.6.3]
  │  │  │  └─ dependencies of r-vctrs displayed above
  │  │  └─ r-withr 3.0.3 [required: any]
  │  │     └─ dependencies of r-withr displayed above
  │  ├─ r-jsonlite 2.0.0 [required: any]
  │  │  └─ dependencies of r-jsonlite displayed above
  │  ├─ r-openssl 2.4.2 [required: any]
  │  │  └─ dependencies of r-openssl displayed above
  │  ├─ r-purrr 1.2.2 [required: >=1.0.0]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-ragg 1.5.2 [required: >=1.4.0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libfreetype 2.14.3 [required: >=2.14.2]
  │  │  │  └─ dependencies of libfreetype displayed above
  │  │  ├─ libfreetype6 2.14.3 [required: >=2.14.2]
  │  │  │  └─ dependencies of libfreetype6 displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libjpeg-turbo 3.2.0 [required: >=3.1.2,<4.0a0]
  │  │  │  └─ dependencies of libjpeg-turbo displayed above
  │  │  ├─ libpng 1.6.58 [required: >=1.6.55,<1.7.0a0]
  │  │  │  └─ dependencies of libpng displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ libtiff 4.7.2 [required: >=4.7.1,<4.8.0a0]
  │  │  │  └─ dependencies of libtiff displayed above
  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  └─ dependencies of libzlib displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-systemfonts 1.3.2 [required: >=1.0.3]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libfreetype 2.14.3 [required: >=2.14.2]
  │  │  │  │  └─ dependencies of libfreetype displayed above
  │  │  │  ├─ libfreetype6 2.14.3 [required: >=2.14.2]
  │  │  │  │  └─ dependencies of libfreetype6 displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-base64enc 0.1_6 [required: any]
  │  │  │  │  └─ dependencies of r-base64enc displayed above
  │  │  │  ├─ r-cpp11 0.5.5 [required: >=0.2.1]
  │  │  │  │  └─ dependencies of r-cpp11 displayed above
  │  │  │  ├─ r-jsonlite 2.0.0 [required: any]
  │  │  │  │  └─ dependencies of r-jsonlite displayed above
  │  │  │  └─ r-lifecycle 1.0.5 [required: any]
  │  │  │     └─ dependencies of r-lifecycle displayed above
  │  │  └─ r-textshaping 1.0.5 [required: >=0.3.0]
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     ├─ fribidi 1.0.17 [required: >=1.0.16,<2.0a0]
  │  │     │  └─ dependencies of fribidi displayed above
  │  │     ├─ harfbuzz 14.5.0 [required: >=12.3.2]
  │  │     │  └─ libharfbuzz-devel 14.5.0 [required: 14.5.0, h23af247_0]
  │  │     │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │     ├─ cairo 1.18.6 [required: >=1.18.6,<2.0a0]
  │  │     │     │  └─ dependencies of cairo displayed above
  │  │     │     ├─ freetype 2.14.3 [required: any]
  │  │     │     │  └─ dependencies of freetype displayed above
  │  │     │     ├─ graphite2 1.3.15 [required: >=1.3.15,<2.0a0]
  │  │     │     │  └─ dependencies of graphite2 displayed above
  │  │     │     ├─ icu 78.3 [required: >=78.3,<79.0a0]
  │  │     │     │  └─ dependencies of icu displayed above
  │  │     │     ├─ libfreetype 2.14.3 [required: >=2.14.3]
  │  │     │     │  └─ dependencies of libfreetype displayed above
  │  │     │     ├─ libfreetype6 2.14.3 [required: >=2.14.3]
  │  │     │     │  └─ dependencies of libfreetype6 displayed above
  │  │     │     ├─ libgcc 16.2.0 [required: >=15]
  │  │     │     │  └─ dependencies of libgcc displayed above
  │  │     │     ├─ libglib 2.90.0 [required: >=2.90.0,<3.0a0]
  │  │     │     │  └─ dependencies of libglib displayed above
  │  │     │     ├─ libharfbuzz 14.5.0 [required: 14.5.0, h23af247_0]
  │  │     │     │  └─ dependencies of libharfbuzz displayed above
  │  │     │     ├─ libpng 1.6.58 [required: >=1.6.58,<1.7.0a0]
  │  │     │     │  └─ dependencies of libpng displayed above
  │  │     │     ├─ libstdcxx 16.2.0 [required: >=15]
  │  │     │     │  └─ dependencies of libstdcxx displayed above
  │  │     │     └─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │     │        └─ dependencies of libzlib displayed above
  │  │     ├─ libfreetype 2.14.3 [required: >=2.14.2]
  │  │     │  └─ dependencies of libfreetype displayed above
  │  │     ├─ libfreetype6 2.14.3 [required: >=2.14.2]
  │  │     │  └─ dependencies of libfreetype6 displayed above
  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │     │  └─ dependencies of libgcc displayed above
  │  │     ├─ libstdcxx 16.2.0 [required: >=14]
  │  │     │  └─ dependencies of libstdcxx displayed above
  │  │     ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     │  └─ dependencies of r-base displayed above
  │  │     ├─ r-cpp11 0.5.5 [required: >=0.2.1]
  │  │     │  └─ dependencies of r-cpp11 displayed above
  │  │     ├─ r-lifecycle 1.0.5 [required: any]
  │  │     │  └─ dependencies of r-lifecycle displayed above
  │  │     ├─ r-stringi 1.8.9 [required: any]
  │  │     │  └─ dependencies of r-stringi displayed above
  │  │     └─ r-systemfonts 1.3.2 [required: >=1.3.0]
  │  │        └─ dependencies of r-systemfonts displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.1.4]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-rmarkdown 2.32 [required: >=2.27]
  │  │  ├─ pandoc 3.11 [required: >=2.8]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-bslib 0.12.0 [required: >=0.2.5.1]
  │  │  │  └─ dependencies of r-bslib displayed above
  │  │  ├─ r-evaluate 1.0.5 [required: >=0.13]
  │  │  │  └─ dependencies of r-evaluate displayed above
  │  │  ├─ r-fontawesome 0.5.3 [required: >=0.5.0]
  │  │  │  └─ dependencies of r-fontawesome displayed above
  │  │  ├─ r-htmltools 0.5.9 [required: >=0.5.1]
  │  │  │  └─ dependencies of r-htmltools displayed above
  │  │  ├─ r-jquerylib 0.1.4 [required: any]
  │  │  │  └─ dependencies of r-jquerylib displayed above
  │  │  ├─ r-jsonlite 2.0.0 [required: any]
  │  │  │  └─ dependencies of r-jsonlite displayed above
  │  │  ├─ r-knitr 1.52 [required: >=1.50]
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-evaluate 1.0.5 [required: >=0.15]
  │  │  │  │  └─ dependencies of r-evaluate displayed above
  │  │  │  ├─ r-highr 0.12 [required: >=0.11]
  │  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  │  └─ r-xfun 0.60 [required: >=0.18]
  │  │  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │     │  └─ dependencies of libgcc displayed above
  │  │  │  │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │        └─ dependencies of r-base displayed above
  │  │  │  ├─ r-xfun 0.60 [required: >=0.52]
  │  │  │  │  └─ dependencies of r-xfun displayed above
  │  │  │  └─ r-yaml 2.3.12 [required: >=2.1.19]
  │  │  │     └─ dependencies of r-yaml displayed above
  │  │  ├─ r-tinytex 0.60 [required: >=0.31]
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  └─ r-xfun 0.60 [required: >=0.48]
  │  │  │     └─ dependencies of r-xfun displayed above
  │  │  ├─ r-xfun 0.60 [required: >=0.36]
  │  │  │  └─ dependencies of r-xfun displayed above
  │  │  └─ r-yaml 2.3.12 [required: >=2.1.19]
  │  │     └─ dependencies of r-yaml displayed above
  │  ├─ r-tibble 3.3.1 [required: any]
  │  │  └─ dependencies of r-tibble displayed above
  │  ├─ r-whisker 0.4.1 [required: any]
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-withr 3.0.3 [required: >=2.4.3]
  │  │  └─ dependencies of r-withr displayed above
  │  ├─ r-xml2 1.6.0 [required: >=1.3.1]
  │  │  └─ dependencies of r-xml2 displayed above
  │  └─ r-yaml 2.3.12 [required: any]
  │     └─ dependencies of r-yaml displayed above
  ├─ r-pkgload 1.5.3 [required: >=1.5.1]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: >=3.3.0]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-desc 1.4.3 [required: any]
  │  │  └─ dependencies of r-desc displayed above
  │  ├─ r-fs 2.1.0 [required: any]
  │  │  └─ dependencies of r-fs displayed above
  │  ├─ r-glue 1.8.1 [required: any]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-pkgbuild 1.4.8 [required: any]
  │  │  └─ dependencies of r-pkgbuild displayed above
  │  ├─ r-processx 3.9.0 [required: any]
  │  │  └─ dependencies of r-processx displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.1.1]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-rprojroot 2.1.1 [required: any]
  │  │  └─ dependencies of r-rprojroot displayed above
  │  └─ r-withr 3.0.3 [required: >=2.4.3]
  │     └─ dependencies of r-withr displayed above
  ├─ r-profvis 0.4.0 [required: >=0.4.0]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-htmlwidgets 1.6.4 [required: >=0.3.2]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-htmltools 0.5.9 [required: >=0.5.7]
  │  │  │  └─ dependencies of r-htmltools displayed above
  │  │  ├─ r-jsonlite 2.0.0 [required: >=0.9.16]
  │  │  │  └─ dependencies of r-jsonlite displayed above
  │  │  ├─ r-knitr 1.52 [required: >=1.8]
  │  │  │  └─ dependencies of r-knitr displayed above
  │  │  ├─ r-rmarkdown 2.32 [required: any]
  │  │  │  └─ dependencies of r-rmarkdown displayed above
  │  │  └─ r-yaml 2.3.12 [required: any]
  │  │     └─ dependencies of r-yaml displayed above
  │  ├─ r-purrr 1.2.2 [required: any]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-rlang 1.3.0 [required: >=0.4.9]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-stringr 1.6.0 [required: any]
  │  │  └─ dependencies of r-stringr displayed above
  │  └─ r-vctrs 0.7.3 [required: any]
  │     └─ dependencies of r-vctrs displayed above
  ├─ r-rcmdcheck 1.4.0 [required: >=1.4.0]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-callr 3.7.6 [required: >=3.1.1.9000]
  │  │  └─ dependencies of r-callr displayed above
  │  ├─ r-cli 3.6.6 [required: >=3.0.0]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-curl 8.0.0 [required: any]
  │  │  └─ dependencies of r-curl displayed above
  │  ├─ r-desc 1.4.3 [required: >=1.2.0]
  │  │  └─ dependencies of r-desc displayed above
  │  ├─ r-digest 0.6.39 [required: any]
  │  │  └─ dependencies of r-digest displayed above
  │  ├─ r-pkgbuild 1.4.8 [required: any]
  │  │  └─ dependencies of r-pkgbuild displayed above
  │  ├─ r-prettyunits 1.2.0 [required: any]
  │  │  └─ dependencies of r-prettyunits displayed above
  │  ├─ r-r6 2.6.1 [required: any]
  │  │  └─ dependencies of r-r6 displayed above
  │  ├─ r-rprojroot 2.1.1 [required: any]
  │  │  └─ dependencies of r-rprojroot displayed above
  │  ├─ r-sessioninfo 1.2.4 [required: >=1.1.1]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: any]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  └─ r-withr 3.0.3 [required: any]
  │  │     └─ dependencies of r-withr displayed above
  │  ├─ r-withr 3.0.3 [required: any]
  │  │  └─ dependencies of r-withr displayed above
  │  └─ r-xopen 1.0.1 [required: any]
  │     ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │  └─ dependencies of r-base displayed above
  │     └─ r-processx 3.9.0 [required: any]
  │        └─ dependencies of r-processx displayed above
  ├─ r-rlang 1.3.0 [required: >=1.2.0]
  │  └─ dependencies of r-rlang displayed above
  ├─ r-roxygen2 8.1.0 [required: >=7.3.3]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-brew 1.0_10 [required: any]
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: >=3.3.0]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-commonmark 2.0.0 [required: any]
  │  │  └─ dependencies of r-commonmark displayed above
  │  ├─ r-desc 1.4.3 [required: >=1.2.0]
  │  │  └─ dependencies of r-desc displayed above
  │  ├─ r-knitr 1.52 [required: any]
  │  │  └─ dependencies of r-knitr displayed above
  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-pkgload 1.5.3 [required: >=1.5.2]
  │  │  └─ dependencies of r-pkgload displayed above
  │  ├─ r-r6 2.6.1 [required: >=2.1.2]
  │  │  └─ dependencies of r-r6 displayed above
  │  ├─ r-rdtools 0.1.0 [required: >=0.1.0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.1.0]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-withr 3.0.3 [required: any]
  │  │  └─ dependencies of r-withr displayed above
  │  └─ r-xml2 1.6.0 [required: any]
  │     └─ dependencies of r-xml2 displayed above
  ├─ r-rversions 3.0.0 [required: >=3.0.0]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-curl 8.0.0 [required: any]
  │  │  └─ dependencies of r-curl displayed above
  │  └─ r-xml2 1.6.0 [required: >=1.0.0]
  │     └─ dependencies of r-xml2 displayed above
  ├─ r-sessioninfo 1.2.4 [required: >=1.2.3]
  │  └─ dependencies of r-sessioninfo displayed above
  ├─ r-testthat 3.3.2 [required: >=3.3.2]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-brio 1.1.5 [required: >=1.1.3]
  │  │  └─ dependencies of r-brio displayed above
  │  ├─ r-callr 3.7.6 [required: >=3.7.3]
  │  │  └─ dependencies of r-callr displayed above
  │  ├─ r-cli 3.6.6 [required: >=3.6.1]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-desc 1.4.3 [required: >=1.4.2]
  │  │  └─ dependencies of r-desc displayed above
  │  ├─ r-digest 0.6.39 [required: >=0.6.33]
  │  │  └─ dependencies of r-digest displayed above
  │  ├─ r-evaluate 1.0.5 [required: >=1.0.1]
  │  │  └─ dependencies of r-evaluate displayed above
  │  ├─ r-jsonlite 2.0.0 [required: >=1.8.7]
  │  │  └─ dependencies of r-jsonlite displayed above
  │  ├─ r-lifecycle 1.0.5 [required: >=1.0.3]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-magrittr 2.0.5 [required: >=2.0.3]
  │  │  └─ dependencies of r-magrittr displayed above
  │  ├─ r-pkgload 1.5.3 [required: >=1.3.2.1]
  │  │  └─ dependencies of r-pkgload displayed above
  │  ├─ r-praise 1.0.0 [required: >=1.0.0]
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-processx 3.9.0 [required: >=3.8.2]
  │  │  └─ dependencies of r-processx displayed above
  │  ├─ r-ps 1.9.3 [required: >=1.7.5]
  │  │  └─ dependencies of r-ps displayed above
  │  ├─ r-r6 2.6.1 [required: >=2.5.1]
  │  │  └─ dependencies of r-r6 displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.1.1]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-waldo 0.6.2 [required: >=0.6.0]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: any]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-diffobj 0.3.9 [required: >=0.3.4]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  └─ r-crayon 1.5.3 [required: >=1.3.2]
  │  │  │     └─ dependencies of r-crayon displayed above
  │  │  ├─ r-fansi 1.0.7 [required: any]
  │  │  │  └─ dependencies of r-fansi displayed above
  │  │  ├─ r-glue 1.8.1 [required: any]
  │  │  │  └─ dependencies of r-glue displayed above
  │  │  ├─ r-rematch2 2.1.2 [required: any]
  │  │  │  └─ dependencies of r-rematch2 displayed above
  │  │  ├─ r-rlang 1.3.0 [required: >=1.0.0]
  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  └─ r-tibble 3.3.1 [required: any]
  │  │     └─ dependencies of r-tibble displayed above
  │  └─ r-withr 3.0.3 [required: >=3.0.2]
  │     └─ dependencies of r-withr displayed above
  ├─ r-urlchecker 2.0.0 [required: >=1.0.1]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: any]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-curl 8.0.0 [required: any]
  │  │  └─ dependencies of r-curl displayed above
  │  ├─ r-gitcreds 0.1.2 [required: any]
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.1.0]
  │  │  └─ dependencies of r-rlang displayed above
  │  └─ r-xml2 1.6.0 [required: any]
  │     └─ dependencies of r-xml2 displayed above
  ├─ r-usethis 3.2.1 [required: >=3.2.1]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: any]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-clipr 0.8.1 [required: >=0.3.0]
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-crayon 1.5.3 [required: any]
  │  │  └─ dependencies of r-crayon displayed above
  │  ├─ r-curl 8.0.0 [required: >=2.7]
  │  │  └─ dependencies of r-curl displayed above
  │  ├─ r-desc 1.4.3 [required: any]
  │  │  └─ dependencies of r-desc displayed above
  │  ├─ r-ellipsis 0.3.3 [required: any]
  │  │  └─ dependencies of r-ellipsis displayed above
  │  ├─ r-fs 2.1.0 [required: >=1.3.0]
  │  │  └─ dependencies of r-fs displayed above
  │  ├─ r-gert 2.4.1 [required: >=1.0.2]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libgit2 1.9.7 [required: >=1.9.6,<1.10.0a0]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libssh2 1.11.1 [required: >=1.11.1,<2.0a0]
  │  │  │  │  └─ dependencies of libssh2 displayed above
  │  │  │  ├─ openssl 3.6.4 [required: >=3.5.8,<4.0a0]
  │  │  │  │  └─ dependencies of openssl displayed above
  │  │  │  ├─ libzlib 1.3.2 [required: >=1.3.2,<2.0a0]
  │  │  │  │  └─ dependencies of libzlib displayed above
  │  │  │  └─ pcre2 10.47 [required: >=10.47,<10.48.0a0]
  │  │  │     └─ dependencies of pcre2 displayed above
  │  │  ├─ r-askpass 1.2.1 [required: any]
  │  │  │  └─ dependencies of r-askpass displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-credentials 2.0.3 [required: >=1.2.1]
  │  │  │  ├─ r-askpass 1.2.1 [required: any]
  │  │  │  │  └─ dependencies of r-askpass displayed above
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-curl 8.0.0 [required: any]
  │  │  │  │  └─ dependencies of r-curl displayed above
  │  │  │  ├─ r-jsonlite 2.0.0 [required: any]
  │  │  │  │  └─ dependencies of r-jsonlite displayed above
  │  │  │  ├─ r-openssl 2.4.2 [required: >=1.3]
  │  │  │  │  └─ dependencies of r-openssl displayed above
  │  │  │  └─ r-sys 3.4.3 [required: >=2.1]
  │  │  │     └─ dependencies of r-sys displayed above
  │  │  ├─ r-openssl 2.4.2 [required: >=2.0.3]
  │  │  │  └─ dependencies of r-openssl displayed above
  │  │  ├─ r-rstudioapi 0.19.0 [required: >=0.11]
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  └─ r-zip 3.0.2 [required: >=2.1.0]
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │     │  └─ dependencies of libgcc displayed above
  │  │     ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     │  └─ dependencies of r-base displayed above
  │  │     └─ r-cli 3.6.6 [required: any]
  │  │        └─ dependencies of r-cli displayed above
  │  ├─ r-gh 1.6.1 [required: >=1.2.0]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: >=3.0.1]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-gitcreds 0.1.2 [required: any]
  │  │  │  └─ dependencies of r-gitcreds displayed above
  │  │  ├─ r-httr2 1.3.0 [required: any]
  │  │  │  └─ dependencies of r-httr2 displayed above
  │  │  ├─ r-ini 0.3.1 [required: any]
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  ├─ r-jsonlite 2.0.0 [required: any]
  │  │  │  └─ dependencies of r-jsonlite displayed above
  │  │  └─ r-rlang 1.3.0 [required: >=1.0.0]
  │  │     └─ dependencies of r-rlang displayed above
  │  ├─ r-glue 1.8.1 [required: >=1.3.0]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-jsonlite 2.0.0 [required: any]
  │  │  └─ dependencies of r-jsonlite displayed above
  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-purrr 1.2.2 [required: any]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-rappdirs 0.3.4 [required: any]
  │  │  └─ dependencies of r-rappdirs displayed above
  │  ├─ r-rlang 1.3.0 [required: >=0.4.3]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-rprojroot 2.1.1 [required: >=1.2]
  │  │  └─ dependencies of r-rprojroot displayed above
  │  ├─ r-rstudioapi 0.19.0 [required: any]
  │  │  └─ dependencies of r-rstudioapi displayed above
  │  ├─ r-whisker 0.4.1 [required: any]
  │  │  └─ dependencies of r-whisker displayed above
  │  ├─ r-withr 3.0.3 [required: >=2.3.0]
  │  │  └─ dependencies of r-withr displayed above
  │  └─ r-yaml 2.3.12 [required: any]
  │     └─ dependencies of r-yaml displayed above
  └─ r-withr 3.0.3 [required: >=3.0.2]
     └─ dependencies of r-withr displayed above
r-nycflights13==1.0.2
  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  └─ dependencies of r-base displayed above
  └─ r-tibble 3.3.1 [required: any]
     └─ dependencies of r-tibble displayed above
r-forecast==9.0.2
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  └─ dependencies of libblas displayed above
  ├─ libgcc 16.2.0 [required: >=14]
  │  └─ dependencies of libgcc displayed above
  ├─ libstdcxx 16.2.0 [required: >=14]
  │  └─ dependencies of libstdcxx displayed above
  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  └─ dependencies of r-base displayed above
  ├─ r-colorspace 2.1_3 [required: any]
  │  └─ dependencies of r-colorspace displayed above
  ├─ r-fracdiff 1.5_4 [required: any]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  └─ dependencies of libblas displayed above
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     └─ dependencies of r-base displayed above
  ├─ r-generics 0.1.4 [required: >=0.1.2]
  │  └─ dependencies of r-generics displayed above
  ├─ r-ggplot2 4.0.3 [required: >=2.2.1]
  │  └─ dependencies of r-ggplot2 displayed above
  ├─ r-lmtest 0.9_40 [required: any]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libgfortran 16.2.0 [required: any]
  │  │  └─ dependencies of libgfortran displayed above
  │  ├─ libgfortran5 16.2.0 [required: >=14.3.0]
  │  │  └─ dependencies of libgfortran5 displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  └─ r-zoo 1.9_0 [required: any]
  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     ├─ libgcc 16.2.0 [required: >=14]
  │     │  └─ dependencies of libgcc displayed above
  │     ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │  └─ dependencies of r-base displayed above
  │     └─ r-lattice 0.23_1 [required: >=0.20_27]
  │        └─ dependencies of r-lattice displayed above
  ├─ r-magrittr 2.0.5 [required: any]
  │  └─ dependencies of r-magrittr displayed above
  ├─ r-nnet 7.3_21 [required: any]
  │  └─ dependencies of r-nnet displayed above
  ├─ r-rcpp 1.1.2 [required: >=0.11.0]
  │  └─ dependencies of r-rcpp displayed above
  ├─ r-rcpparmadillo 15.6.0_1 [required: >=0.2.35]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ _openmp_mutex 4.5 [required: >=4.5]
  │  │  └─ dependencies of _openmp_mutex displayed above
  │  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  └─ dependencies of libblas displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ liblapack 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  └─ dependencies of liblapack displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  └─ r-rcpp 1.1.2 [required: >=0.11.0]
  │     └─ dependencies of r-rcpp displayed above
  ├─ r-timedate 4052.112 [required: any]
  │  └─ dependencies of r-timedate displayed above
  ├─ r-tseries 0.10_63 [required: any]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  └─ dependencies of libblas displayed above
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libgfortran 16.2.0 [required: any]
  │  │  └─ dependencies of libgfortran displayed above
  │  ├─ libgfortran5 16.2.0 [required: >=15.3.0]
  │  │  └─ dependencies of libgfortran5 displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-quadprog 1.5_8 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  └─ dependencies of libblas displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libgfortran 16.2.0 [required: any]
  │  │  │  └─ dependencies of libgfortran displayed above
  │  │  ├─ libgfortran5 16.2.0 [required: >=14.3.0]
  │  │  │  └─ dependencies of libgfortran5 displayed above
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-quantmod 0.4.29 [required: >=0.4_9]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-curl 8.0.0 [required: any]
  │  │  │  └─ dependencies of r-curl displayed above
  │  │  ├─ r-jsonlite 2.0.0 [required: >=1.1]
  │  │  │  └─ dependencies of r-jsonlite displayed above
  │  │  ├─ r-ttr 0.24.4 [required: >=0.2]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-curl 8.0.0 [required: any]
  │  │  │  │  └─ dependencies of r-curl displayed above
  │  │  │  ├─ r-xts 0.14.3 [required: >=0.10_0]
  │  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  │  └─ r-zoo 1.9_0 [required: >=1.7_12]
  │  │  │  │     └─ dependencies of r-zoo displayed above
  │  │  │  └─ r-zoo 1.9_0 [required: any]
  │  │  │     └─ dependencies of r-zoo displayed above
  │  │  ├─ r-xts 0.14.3 [required: >=0.9_0]
  │  │  │  └─ dependencies of r-xts displayed above
  │  │  └─ r-zoo 1.9_0 [required: any]
  │  │     └─ dependencies of r-zoo displayed above
  │  └─ r-zoo 1.9_0 [required: any]
  │     └─ dependencies of r-zoo displayed above
  ├─ r-urca 1.3_4 [required: any]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libgfortran 16.2.0 [required: any]
  │  │  └─ dependencies of libgfortran displayed above
  │  ├─ libgfortran5 16.2.0 [required: >=14.3.0]
  │  │  └─ dependencies of libgfortran5 displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  └─ r-nlme 3.1_170 [required: any]
  │     └─ dependencies of r-nlme displayed above
  ├─ r-withr 3.0.3 [required: any]
  │  └─ dependencies of r-withr displayed above
  └─ r-zoo 1.9_0 [required: any]
     └─ dependencies of r-zoo displayed above
r-tidyverse==2.0.0
  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  └─ dependencies of r-base displayed above
  ├─ r-broom 1.0.13 [required: >=1.0.3]
  │  ├─ r-backports 1.5.1 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-dplyr 1.2.1 [required: >=1.0.0]
  │  │  └─ dependencies of r-dplyr displayed above
  │  ├─ r-ellipsis 0.3.3 [required: any]
  │  │  └─ dependencies of r-ellipsis displayed above
  │  ├─ r-generics 0.1.4 [required: >=0.0.2]
  │  │  └─ dependencies of r-generics displayed above
  │  ├─ r-ggplot2 4.0.3 [required: any]
  │  │  └─ dependencies of r-ggplot2 displayed above
  │  ├─ r-glue 1.8.1 [required: any]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-purrr 1.2.2 [required: any]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-rlang 1.3.0 [required: any]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-stringr 1.6.0 [required: any]
  │  │  └─ dependencies of r-stringr displayed above
  │  ├─ r-tibble 3.3.1 [required: >=3.0.0]
  │  │  └─ dependencies of r-tibble displayed above
  │  └─ r-tidyr 1.3.2 [required: >=1.0.0]
  │     └─ dependencies of r-tidyr displayed above
  ├─ r-cli 3.6.6 [required: >=3.6.0]
  │  └─ dependencies of r-cli displayed above
  ├─ r-conflicted 1.2.0 [required: >=1.2.0]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: >=3.4.0]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-memoise 2.0.1 [required: any]
  │  │  └─ dependencies of r-memoise displayed above
  │  └─ r-rlang 1.3.0 [required: >=1.0.0]
  │     └─ dependencies of r-rlang displayed above
  ├─ r-dbplyr 2.6.0 [required: >=2.3.0]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-blob 1.3.0 [required: >=1.2.0]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-rlang 1.3.0 [required: any]
  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  └─ r-vctrs 0.7.3 [required: >=0.2.1]
  │  │     └─ dependencies of r-vctrs displayed above
  │  ├─ r-cli 3.6.6 [required: >=3.6.1]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-dbi 1.3.0 [required: >=1.1.3]
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-dplyr 1.2.1 [required: >=1.1.2]
  │  │  └─ dependencies of r-dplyr displayed above
  │  ├─ r-glue 1.8.1 [required: >=1.6.2]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-lifecycle 1.0.5 [required: >=1.0.3]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-magrittr 2.0.5 [required: any]
  │  │  └─ dependencies of r-magrittr displayed above
  │  ├─ r-pillar 1.11.1 [required: >=1.9.0]
  │  │  └─ dependencies of r-pillar displayed above
  │  ├─ r-purrr 1.2.2 [required: >=1.0.1]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-r6 2.6.1 [required: >=2.2.2]
  │  │  └─ dependencies of r-r6 displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.1.1]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-tibble 3.3.1 [required: >=3.2.1]
  │  │  └─ dependencies of r-tibble displayed above
  │  ├─ r-tidyr 1.3.2 [required: >=1.3.0]
  │  │  └─ dependencies of r-tidyr displayed above
  │  ├─ r-tidyselect 1.2.1 [required: >=1.2.1]
  │  │  └─ dependencies of r-tidyselect displayed above
  │  ├─ r-vctrs 0.7.3 [required: >=0.6.3]
  │  │  └─ dependencies of r-vctrs displayed above
  │  └─ r-withr 3.0.3 [required: >=2.5.0]
  │     └─ dependencies of r-withr displayed above
  ├─ r-dplyr 1.2.1 [required: >=1.1.0]
  │  └─ dependencies of r-dplyr displayed above
  ├─ r-dtplyr 1.3.3 [required: >=1.2.2]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-crayon 1.5.3 [required: any]
  │  │  └─ dependencies of r-crayon displayed above
  │  ├─ r-data.table 1.18.6.1 [required: >=1.13.0]
  │  │  └─ dependencies of r-data.table displayed above
  │  ├─ r-dplyr 1.2.1 [required: >=1.0.3]
  │  │  └─ dependencies of r-dplyr displayed above
  │  ├─ r-ellipsis 0.3.3 [required: any]
  │  │  └─ dependencies of r-ellipsis displayed above
  │  ├─ r-glue 1.8.1 [required: any]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-rlang 1.3.0 [required: any]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-tibble 3.3.1 [required: any]
  │  │  └─ dependencies of r-tibble displayed above
  │  ├─ r-tidyselect 1.2.1 [required: any]
  │  │  └─ dependencies of r-tidyselect displayed above
  │  └─ r-vctrs 0.7.3 [required: any]
  │     └─ dependencies of r-vctrs displayed above
  ├─ r-forcats 1.0.1 [required: >=1.0.0]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: any]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-ellipsis 0.3.3 [required: any]
  │  │  └─ dependencies of r-ellipsis displayed above
  │  ├─ r-glue 1.8.1 [required: any]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-magrittr 2.0.5 [required: any]
  │  │  └─ dependencies of r-magrittr displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.0.0]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-tibble 3.3.1 [required: any]
  │  │  └─ dependencies of r-tibble displayed above
  │  └─ r-withr 3.0.3 [required: any]
  │     └─ dependencies of r-withr displayed above
  ├─ r-ggplot2 4.0.3 [required: >=3.4.1]
  │  └─ dependencies of r-ggplot2 displayed above
  ├─ r-googledrive 2.1.2 [required: >=2.0.0]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: >=3.0.0]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-gargle 1.6.1 [required: >=1.6.0]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: >=3.0.0]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-fs 2.1.0 [required: >=1.3.1]
  │  │  │  └─ dependencies of r-fs displayed above
  │  │  ├─ r-glue 1.8.1 [required: >=1.3.0]
  │  │  │  └─ dependencies of r-glue displayed above
  │  │  ├─ r-httr 1.4.9 [required: >=1.4.0]
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-curl 8.0.0 [required: >=0.9.1]
  │  │  │  │  └─ dependencies of r-curl displayed above
  │  │  │  ├─ r-jsonlite 2.0.0 [required: any]
  │  │  │  │  └─ dependencies of r-jsonlite displayed above
  │  │  │  ├─ r-mime 0.13 [required: any]
  │  │  │  │  └─ dependencies of r-mime displayed above
  │  │  │  ├─ r-openssl 2.4.2 [required: >=0.8]
  │  │  │  │  └─ dependencies of r-openssl displayed above
  │  │  │  └─ r-r6 2.6.1 [required: any]
  │  │  │     └─ dependencies of r-r6 displayed above
  │  │  ├─ r-jsonlite 2.0.0 [required: any]
  │  │  │  └─ dependencies of r-jsonlite displayed above
  │  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  ├─ r-openssl 2.4.2 [required: any]
  │  │  │  └─ dependencies of r-openssl displayed above
  │  │  ├─ r-rappdirs 0.3.4 [required: any]
  │  │  │  └─ dependencies of r-rappdirs displayed above
  │  │  ├─ r-rlang 1.3.0 [required: >=1.0.0]
  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  ├─ r-rstudioapi 0.19.0 [required: any]
  │  │  │  └─ dependencies of r-rstudioapi displayed above
  │  │  └─ r-withr 3.0.3 [required: any]
  │  │     └─ dependencies of r-withr displayed above
  │  ├─ r-glue 1.8.1 [required: >=1.4.2]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-httr 1.4.9 [required: any]
  │  │  └─ dependencies of r-httr displayed above
  │  ├─ r-jsonlite 2.0.0 [required: any]
  │  │  └─ dependencies of r-jsonlite displayed above
  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-magrittr 2.0.5 [required: any]
  │  │  └─ dependencies of r-magrittr displayed above
  │  ├─ r-pillar 1.11.1 [required: >=1.9.0]
  │  │  └─ dependencies of r-pillar displayed above
  │  ├─ r-purrr 1.2.2 [required: >=1.0.1]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.0.2]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-tibble 3.3.1 [required: >=2.0.0]
  │  │  └─ dependencies of r-tibble displayed above
  │  ├─ r-uuid 1.2_2 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-vctrs 0.7.3 [required: >=0.3.0]
  │  │  └─ dependencies of r-vctrs displayed above
  │  └─ r-withr 3.0.3 [required: any]
  │     └─ dependencies of r-withr displayed above
  ├─ r-googlesheets4 1.1.2 [required: >=1.0.1]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cellranger 1.1.0 [required: any]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-rematch 2.0.0 [required: any]
  │  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     └─ dependencies of r-base displayed above
  │  │  └─ r-tibble 3.3.1 [required: any]
  │  │     └─ dependencies of r-tibble displayed above
  │  ├─ r-cli 3.6.6 [required: >=3.0.0]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-curl 8.0.0 [required: any]
  │  │  └─ dependencies of r-curl displayed above
  │  ├─ r-gargle 1.6.1 [required: >=1.2.0]
  │  │  └─ dependencies of r-gargle displayed above
  │  ├─ r-glue 1.8.1 [required: >=1.3.0]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-googledrive 2.1.2 [required: >=2.0.0]
  │  │  └─ dependencies of r-googledrive displayed above
  │  ├─ r-httr 1.4.9 [required: any]
  │  │  └─ dependencies of r-httr displayed above
  │  ├─ r-ids 1.0.1 [required: any]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-openssl 2.4.2 [required: any]
  │  │  │  └─ dependencies of r-openssl displayed above
  │  │  └─ r-uuid 1.2_2 [required: any]
  │  │     └─ dependencies of r-uuid displayed above
  │  ├─ r-magrittr 2.0.5 [required: any]
  │  │  └─ dependencies of r-magrittr displayed above
  │  ├─ r-purrr 1.2.2 [required: any]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-rematch2 2.1.2 [required: any]
  │  │  └─ dependencies of r-rematch2 displayed above
  │  ├─ r-rlang 1.3.0 [required: >=0.4.11]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-tibble 3.3.1 [required: >=2.1.1]
  │  │  └─ dependencies of r-tibble displayed above
  │  └─ r-vctrs 0.7.3 [required: >=0.2.3]
  │     └─ dependencies of r-vctrs displayed above
  ├─ r-haven 2.5.5 [required: >=2.5.1]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ libzlib 1.3.2 [required: >=1.3.1,<2.0a0]
  │  │  └─ dependencies of libzlib displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: >=3.0.0]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-cpp11 0.5.5 [required: any]
  │  │  └─ dependencies of r-cpp11 displayed above
  │  ├─ r-forcats 1.0.1 [required: >=0.2.0]
  │  │  └─ dependencies of r-forcats displayed above
  │  ├─ r-hms 1.1.4 [required: any]
  │  │  └─ dependencies of r-hms displayed above
  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-readr 2.2.0 [required: >=0.1.0]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: any]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-clipr 0.8.1 [required: any]
  │  │  │  └─ dependencies of r-clipr displayed above
  │  │  ├─ r-cpp11 0.5.5 [required: any]
  │  │  │  └─ dependencies of r-cpp11 displayed above
  │  │  ├─ r-crayon 1.5.3 [required: any]
  │  │  │  └─ dependencies of r-crayon displayed above
  │  │  ├─ r-hms 1.1.4 [required: >=0.4.1]
  │  │  │  └─ dependencies of r-hms displayed above
  │  │  ├─ r-lifecycle 1.0.5 [required: >=0.2.0]
  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  ├─ r-r6 2.6.1 [required: any]
  │  │  │  └─ dependencies of r-r6 displayed above
  │  │  ├─ r-rlang 1.3.0 [required: any]
  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  ├─ r-tibble 3.3.1 [required: any]
  │  │  │  └─ dependencies of r-tibble displayed above
  │  │  ├─ r-tzdb 0.5.0 [required: >=0.1.1]
  │  │  │  └─ dependencies of r-tzdb displayed above
  │  │  └─ r-vroom 1.7.1 [required: >=1.5.4]
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │     │  └─ dependencies of libgcc displayed above
  │  │     ├─ libstdcxx 16.2.0 [required: >=14]
  │  │     │  └─ dependencies of libstdcxx displayed above
  │  │     ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     │  └─ dependencies of r-base displayed above
  │  │     ├─ r-bit64 4.8.6 [required: any]
  │  │     │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │  ├─ libgcc 16.2.0 [required: >=15]
  │  │     │  │  └─ dependencies of libgcc displayed above
  │  │     │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     │  │  └─ dependencies of r-base displayed above
  │  │     │  └─ r-bit 4.6.0 [required: >=4.0.0]
  │  │     │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     │     ├─ libgcc 16.2.0 [required: >=14]
  │  │     │     │  └─ dependencies of libgcc displayed above
  │  │     │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     │        └─ dependencies of r-base displayed above
  │  │     ├─ r-cli 3.6.6 [required: any]
  │  │     │  └─ dependencies of r-cli displayed above
  │  │     ├─ r-cpp11 0.5.5 [required: >=0.2.0]
  │  │     │  └─ dependencies of r-cpp11 displayed above
  │  │     ├─ r-crayon 1.5.3 [required: any]
  │  │     │  └─ dependencies of r-crayon displayed above
  │  │     ├─ r-glue 1.8.1 [required: any]
  │  │     │  └─ dependencies of r-glue displayed above
  │  │     ├─ r-hms 1.1.4 [required: any]
  │  │     │  └─ dependencies of r-hms displayed above
  │  │     ├─ r-lifecycle 1.0.5 [required: any]
  │  │     │  └─ dependencies of r-lifecycle displayed above
  │  │     ├─ r-progress 1.2.3 [required: >=1.2.1]
  │  │     │  └─ dependencies of r-progress displayed above
  │  │     ├─ r-rlang 1.3.0 [required: >=0.4.2]
  │  │     │  └─ dependencies of r-rlang displayed above
  │  │     ├─ r-tibble 3.3.1 [required: >=2.0.0]
  │  │     │  └─ dependencies of r-tibble displayed above
  │  │     ├─ r-tidyselect 1.2.1 [required: any]
  │  │     │  └─ dependencies of r-tidyselect displayed above
  │  │     ├─ r-tzdb 0.5.0 [required: >=0.1.1]
  │  │     │  └─ dependencies of r-tzdb displayed above
  │  │     ├─ r-vctrs 0.7.3 [required: >=0.2.0]
  │  │     │  └─ dependencies of r-vctrs displayed above
  │  │     └─ r-withr 3.0.3 [required: any]
  │  │        └─ dependencies of r-withr displayed above
  │  ├─ r-rlang 1.3.0 [required: >=0.4.0]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-tibble 3.3.1 [required: any]
  │  │  └─ dependencies of r-tibble displayed above
  │  ├─ r-tidyselect 1.2.1 [required: any]
  │  │  └─ dependencies of r-tidyselect displayed above
  │  └─ r-vctrs 0.7.3 [required: >=0.3.0]
  │     └─ dependencies of r-vctrs displayed above
  ├─ r-hms 1.1.4 [required: >=1.1.2]
  │  └─ dependencies of r-hms displayed above
  ├─ r-httr 1.4.9 [required: >=1.4.4]
  │  └─ dependencies of r-httr displayed above
  ├─ r-jsonlite 2.0.0 [required: >=1.8.4]
  │  └─ dependencies of r-jsonlite displayed above
  ├─ r-lubridate 1.9.5 [required: >=1.9.2]
  │  └─ dependencies of r-lubridate displayed above
  ├─ r-magrittr 2.0.5 [required: >=2.0.3]
  │  └─ dependencies of r-magrittr displayed above
  ├─ r-modelr 0.1.11 [required: >=0.1.10]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-broom 1.0.13 [required: any]
  │  │  └─ dependencies of r-broom displayed above
  │  ├─ r-dplyr 1.2.1 [required: any]
  │  │  └─ dependencies of r-dplyr displayed above
  │  ├─ r-magrittr 2.0.5 [required: any]
  │  │  └─ dependencies of r-magrittr displayed above
  │  ├─ r-purrr 1.2.2 [required: >=0.2.2]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-rlang 1.3.0 [required: >=0.2.0]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-tibble 3.3.1 [required: any]
  │  │  └─ dependencies of r-tibble displayed above
  │  └─ r-tidyr 1.3.2 [required: >=0.8.0]
  │     └─ dependencies of r-tidyr displayed above
  ├─ r-pillar 1.11.1 [required: >=1.8.1]
  │  └─ dependencies of r-pillar displayed above
  ├─ r-purrr 1.2.2 [required: >=1.0.1]
  │  └─ dependencies of r-purrr displayed above
  ├─ r-ragg 1.5.2 [required: >=1.2.5]
  │  └─ dependencies of r-ragg displayed above
  ├─ r-readr 2.2.0 [required: >=2.1.4]
  │  └─ dependencies of r-readr displayed above
  ├─ r-readxl 1.5.0.1 [required: >=1.4.2]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=15]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libiconv 1.18 [required: >=1.18,<2.0a0]
  │  │  └─ dependencies of libiconv displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=15]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cellranger 1.1.0 [required: any]
  │  │  └─ dependencies of r-cellranger displayed above
  │  ├─ r-cpp11 0.5.5 [required: >=0.4.0]
  │  │  └─ dependencies of r-cpp11 displayed above
  │  ├─ r-progress 1.2.3 [required: any]
  │  │  └─ dependencies of r-progress displayed above
  │  └─ r-tibble 3.3.1 [required: >=2.0.1]
  │     └─ dependencies of r-tibble displayed above
  ├─ r-reprex 2.1.1 [required: >=2.0.2]
  │  ├─ pandoc 3.11 [required: >=2.0]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-callr 3.7.6 [required: >=3.6.0]
  │  │  └─ dependencies of r-callr displayed above
  │  ├─ r-cli 3.6.6 [required: >=3.2.0]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-clipr 0.8.1 [required: >=0.4.0]
  │  │  └─ dependencies of r-clipr displayed above
  │  ├─ r-fs 2.1.0 [required: any]
  │  │  └─ dependencies of r-fs displayed above
  │  ├─ r-glue 1.8.1 [required: any]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-knitr 1.52 [required: >=1.23]
  │  │  └─ dependencies of r-knitr displayed above
  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.0.0]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-rmarkdown 2.32 [required: any]
  │  │  └─ dependencies of r-rmarkdown displayed above
  │  ├─ r-rstudioapi 0.19.0 [required: any]
  │  │  └─ dependencies of r-rstudioapi displayed above
  │  └─ r-withr 3.0.3 [required: >=2.3.0]
  │     └─ dependencies of r-withr displayed above
  ├─ r-rlang 1.3.0 [required: >=1.0.6]
  │  └─ dependencies of r-rlang displayed above
  ├─ r-rstudioapi 0.19.0 [required: >=0.14]
  │  └─ dependencies of r-rstudioapi displayed above
  ├─ r-rvest 1.0.5 [required: >=1.0.3]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: any]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-glue 1.8.1 [required: any]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-httr 1.4.9 [required: >=0.5]
  │  │  └─ dependencies of r-httr displayed above
  │  ├─ r-lifecycle 1.0.5 [required: >=1.0.0]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-magrittr 2.0.5 [required: any]
  │  │  └─ dependencies of r-magrittr displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.0.0]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-selectr 0.6_0 [required: any]
  │  │  └─ dependencies of r-selectr displayed above
  │  ├─ r-tibble 3.3.1 [required: any]
  │  │  └─ dependencies of r-tibble displayed above
  │  ├─ r-withr 3.0.3 [required: any]
  │  │  └─ dependencies of r-withr displayed above
  │  └─ r-xml2 1.6.0 [required: >=1.3]
  │     └─ dependencies of r-xml2 displayed above
  ├─ r-stringr 1.6.0 [required: >=1.5.0]
  │  └─ dependencies of r-stringr displayed above
  ├─ r-tibble 3.3.1 [required: >=3.1.8]
  │  └─ dependencies of r-tibble displayed above
  ├─ r-tidyr 1.3.2 [required: >=1.3.0]
  │  └─ dependencies of r-tidyr displayed above
  └─ r-xml2 1.6.0 [required: >=1.3.3]
     └─ dependencies of r-xml2 displayed above
r-tidymodels==1.4.1
  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  └─ dependencies of r-base displayed above
  ├─ r-broom 1.0.13 [required: >=1.0.9]
  │  └─ dependencies of r-broom displayed above
  ├─ r-cli 3.6.6 [required: >=3.6.5]
  │  └─ dependencies of r-cli displayed above
  ├─ r-conflicted 1.2.0 [required: >=1.2.0]
  │  └─ dependencies of r-conflicted displayed above
  ├─ r-dials 1.4.4 [required: >=1.4.2]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: any]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-dicedesign 1.10 [required: any]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │     └─ dependencies of r-base displayed above
  │  ├─ r-dplyr 1.2.1 [required: >=0.8.5]
  │  │  └─ dependencies of r-dplyr displayed above
  │  ├─ r-glue 1.8.1 [required: any]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-hardhat 1.4.3 [required: >=1.1.0]
  │  │  └─ dependencies of r-hardhat displayed above
  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-pillar 1.11.1 [required: any]
  │  │  └─ dependencies of r-pillar displayed above
  │  ├─ r-purrr 1.2.2 [required: any]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.1.0]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-scales 1.4.0 [required: >=1.3.0]
  │  │  └─ dependencies of r-scales displayed above
  │  ├─ r-sfd 0.1.0 [required: any]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: any]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-rlang 1.3.0 [required: any]
  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  └─ r-tibble 3.3.1 [required: any]
  │  │     └─ dependencies of r-tibble displayed above
  │  ├─ r-tibble 3.3.1 [required: any]
  │  │  └─ dependencies of r-tibble displayed above
  │  ├─ r-vctrs 0.7.3 [required: >=0.3.8]
  │  │  └─ dependencies of r-vctrs displayed above
  │  └─ r-withr 3.0.3 [required: any]
  │     └─ dependencies of r-withr displayed above
  ├─ r-dplyr 1.2.1 [required: >=1.1.4]
  │  └─ dependencies of r-dplyr displayed above
  ├─ r-ggplot2 4.0.3 [required: >=3.5.2]
  │  └─ dependencies of r-ggplot2 displayed above
  ├─ r-hardhat 1.4.3 [required: >=1.4.2]
  │  └─ dependencies of r-hardhat displayed above
  ├─ r-infer 1.1.0 [required: >=1.0.9]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-broom 1.0.13 [required: any]
  │  │  └─ dependencies of r-broom displayed above
  │  ├─ r-dplyr 1.2.1 [required: >=0.7.0]
  │  │  └─ dependencies of r-dplyr displayed above
  │  ├─ r-generics 0.1.4 [required: any]
  │  │  └─ dependencies of r-generics displayed above
  │  ├─ r-ggplot2 4.0.3 [required: any]
  │  │  └─ dependencies of r-ggplot2 displayed above
  │  ├─ r-glue 1.8.1 [required: >=1.3.0]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-magrittr 2.0.5 [required: any]
  │  │  └─ dependencies of r-magrittr displayed above
  │  ├─ r-patchwork 1.3.2 [required: any]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-ggplot2 4.0.3 [required: >=3.0.0]
  │  │  │  └─ dependencies of r-ggplot2 displayed above
  │  │  └─ r-gtable 0.3.6 [required: any]
  │  │     └─ dependencies of r-gtable displayed above
  │  ├─ r-purrr 1.2.2 [required: any]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-rlang 1.3.0 [required: >=0.2.0]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-tibble 3.3.1 [required: any]
  │  │  └─ dependencies of r-tibble displayed above
  │  └─ r-tidyr 1.3.2 [required: any]
  │     └─ dependencies of r-tidyr displayed above
  ├─ r-modeldata 1.6.0 [required: >=1.5.1]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-dplyr 1.2.1 [required: any]
  │  │  └─ dependencies of r-dplyr displayed above
  │  ├─ r-mass 7.3_66 [required: any]
  │  │  └─ dependencies of r-mass displayed above
  │  ├─ r-purrr 1.2.2 [required: any]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-rlang 1.3.0 [required: any]
  │  │  └─ dependencies of r-rlang displayed above
  │  └─ r-tibble 3.3.1 [required: any]
  │     └─ dependencies of r-tibble displayed above
  ├─ r-parsnip 1.6.1 [required: >=1.3.2]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: any]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-dplyr 1.2.1 [required: >=1.1.0]
  │  │  └─ dependencies of r-dplyr displayed above
  │  ├─ r-generics 0.1.4 [required: >=0.1.2]
  │  │  └─ dependencies of r-generics displayed above
  │  ├─ r-ggplot2 4.0.3 [required: any]
  │  │  └─ dependencies of r-ggplot2 displayed above
  │  ├─ r-globals 0.19.1 [required: any]
  │  │  └─ dependencies of r-globals displayed above
  │  ├─ r-glue 1.8.1 [required: any]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-hardhat 1.4.3 [required: >=1.1.0]
  │  │  └─ dependencies of r-hardhat displayed above
  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-magrittr 2.0.5 [required: any]
  │  │  └─ dependencies of r-magrittr displayed above
  │  ├─ r-pillar 1.11.1 [required: any]
  │  │  └─ dependencies of r-pillar displayed above
  │  ├─ r-prettyunits 1.2.0 [required: any]
  │  │  └─ dependencies of r-prettyunits displayed above
  │  ├─ r-purrr 1.2.2 [required: >=1.0.0]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-rlang 1.3.0 [required: >=0.3.1]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-tibble 3.3.1 [required: >=2.1.1]
  │  │  └─ dependencies of r-tibble displayed above
  │  ├─ r-tidyr 1.3.2 [required: >=1.3.0]
  │  │  └─ dependencies of r-tidyr displayed above
  │  ├─ r-vctrs 0.7.3 [required: >=0.6.0]
  │  │  └─ dependencies of r-vctrs displayed above
  │  └─ r-withr 3.0.3 [required: any]
  │     └─ dependencies of r-withr displayed above
  ├─ r-purrr 1.2.2 [required: >=1.1.0]
  │  └─ dependencies of r-purrr displayed above
  ├─ r-recipes 1.4.0 [required: >=1.3.1]
  │  └─ dependencies of r-recipes displayed above
  ├─ r-rlang 1.3.0 [required: >=1.1.6]
  │  └─ dependencies of r-rlang displayed above
  ├─ r-rsample 1.3.2 [required: >=1.3.1]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-dplyr 1.2.1 [required: >=1.0.0]
  │  │  └─ dependencies of r-dplyr displayed above
  │  ├─ r-furrr 0.4.0 [required: any]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-ellipsis 0.3.3 [required: any]
  │  │  │  └─ dependencies of r-ellipsis displayed above
  │  │  ├─ r-future 1.76.0 [required: >=1.19.1]
  │  │  │  └─ dependencies of r-future displayed above
  │  │  ├─ r-globals 0.19.1 [required: >=0.13.1]
  │  │  │  └─ dependencies of r-globals displayed above
  │  │  ├─ r-lifecycle 1.0.5 [required: >=0.2.0]
  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  ├─ r-purrr 1.2.2 [required: >=0.3.0]
  │  │  │  └─ dependencies of r-purrr displayed above
  │  │  ├─ r-rlang 1.3.0 [required: >=0.3.0]
  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  └─ r-vctrs 0.7.3 [required: >=0.3.2]
  │  │     └─ dependencies of r-vctrs displayed above
  │  ├─ r-generics 0.1.4 [required: any]
  │  │  └─ dependencies of r-generics displayed above
  │  ├─ r-glue 1.8.1 [required: any]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-pillar 1.11.1 [required: any]
  │  │  └─ dependencies of r-pillar displayed above
  │  ├─ r-purrr 1.2.2 [required: any]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-rlang 1.3.0 [required: >=0.4.10]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-slider 0.3.3 [required: >=0.1.5]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: >=3.4.1]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-rlang 1.3.0 [required: >=1.0.6]
  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  ├─ r-vctrs 0.7.3 [required: >=0.5.0]
  │  │  │  └─ dependencies of r-vctrs displayed above
  │  │  └─ r-warp 0.2.3 [required: any]
  │  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │     ├─ libgcc 16.2.0 [required: >=14]
  │  │     │  └─ dependencies of libgcc displayed above
  │  │     └─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │        └─ dependencies of r-base displayed above
  │  ├─ r-tibble 3.3.1 [required: any]
  │  │  └─ dependencies of r-tibble displayed above
  │  ├─ r-tidyr 1.3.2 [required: any]
  │  │  └─ dependencies of r-tidyr displayed above
  │  ├─ r-tidyselect 1.2.1 [required: any]
  │  │  └─ dependencies of r-tidyselect displayed above
  │  └─ r-vctrs 0.7.3 [required: >=0.5.0]
  │     └─ dependencies of r-vctrs displayed above
  ├─ r-rstudioapi 0.19.0 [required: >=0.17.1]
  │  └─ dependencies of r-rstudioapi displayed above
  ├─ r-tailor 0.1.0 [required: >=0.1.0]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: any]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-dplyr 1.2.1 [required: any]
  │  │  └─ dependencies of r-dplyr displayed above
  │  ├─ r-generics 0.1.4 [required: any]
  │  │  └─ dependencies of r-generics displayed above
  │  ├─ r-hardhat 1.4.3 [required: any]
  │  │  └─ dependencies of r-hardhat displayed above
  │  ├─ r-purrr 1.2.2 [required: any]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.1.0]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-tibble 3.3.1 [required: any]
  │  │  └─ dependencies of r-tibble displayed above
  │  ├─ r-tidyselect 1.2.1 [required: any]
  │  │  └─ dependencies of r-tidyselect displayed above
  │  └─ r-vctrs 0.7.3 [required: any]
  │     └─ dependencies of r-vctrs displayed above
  ├─ r-tidyr 1.3.2 [required: >=1.3.1]
  │  └─ dependencies of r-tidyr displayed above
  ├─ r-tune 2.1.0 [required: >=1.3.0]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: >=3.3.0]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-dials 1.4.4 [required: >=1.4.3]
  │  │  └─ dependencies of r-dials displayed above
  │  ├─ r-dplyr 1.2.1 [required: >=1.1.0]
  │  │  └─ dependencies of r-dplyr displayed above
  │  ├─ r-gaupro 0.2.17 [required: >=0.2.15]
  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  ├─ _openmp_mutex 4.5 [required: >=4.5]
  │  │  │  └─ dependencies of _openmp_mutex displayed above
  │  │  ├─ libblas 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  └─ dependencies of libblas displayed above
  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libgcc displayed above
  │  │  ├─ liblapack 3.11.0 [required: >=3.9.0,<4.0a0]
  │  │  │  └─ dependencies of liblapack displayed above
  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-ggplot2 4.0.3 [required: any]
  │  │  │  └─ dependencies of r-ggplot2 displayed above
  │  │  ├─ r-lbfgs 1.2.1.2 [required: any]
  │  │  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  │  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libgcc displayed above
  │  │  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  │  │  └─ dependencies of libstdcxx displayed above
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  └─ r-rcpp 1.1.2 [required: >=0.11.2]
  │  │  │     └─ dependencies of r-rcpp displayed above
  │  │  ├─ r-mixopt 0.1.3 [required: >0.1.0]
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-dplyr 1.2.1 [required: any]
  │  │  │  │  └─ dependencies of r-dplyr displayed above
  │  │  │  ├─ r-ggplot2 4.0.3 [required: any]
  │  │  │  │  └─ dependencies of r-ggplot2 displayed above
  │  │  │  └─ r-splitfngr 0.1.2 [required: any]
  │  │  │     ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │     │  └─ dependencies of r-base displayed above
  │  │  │     └─ r-lbfgs 1.2.1.2 [required: any]
  │  │  │        └─ dependencies of r-lbfgs displayed above
  │  │  ├─ r-numderiv 2016.8_1.1 [required: any]
  │  │  │  └─ dependencies of r-numderiv displayed above
  │  │  ├─ r-r6 2.6.1 [required: any]
  │  │  │  └─ dependencies of r-r6 displayed above
  │  │  ├─ r-rcpp 1.1.2 [required: any]
  │  │  │  └─ dependencies of r-rcpp displayed above
  │  │  ├─ r-rcpparmadillo 15.6.0_1 [required: any]
  │  │  │  └─ dependencies of r-rcpparmadillo displayed above
  │  │  ├─ r-rmarkdown 2.32 [required: any]
  │  │  │  └─ dependencies of r-rmarkdown displayed above
  │  │  └─ r-tidyr 1.3.2 [required: any]
  │  │     └─ dependencies of r-tidyr displayed above
  │  ├─ r-generics 0.1.4 [required: >=0.1.2]
  │  │  └─ dependencies of r-generics displayed above
  │  ├─ r-ggplot2 4.0.3 [required: any]
  │  │  └─ dependencies of r-ggplot2 displayed above
  │  ├─ r-glue 1.8.1 [required: >=1.6.2]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-hardhat 1.4.3 [required: >=1.4.2]
  │  │  └─ dependencies of r-hardhat displayed above
  │  ├─ r-lifecycle 1.0.5 [required: any]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-parsnip 1.6.1 [required: >=1.5.0]
  │  │  └─ dependencies of r-parsnip displayed above
  │  ├─ r-purrr 1.2.2 [required: >=1.0.0]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-recipes 1.4.0 [required: >=1.3.2]
  │  │  └─ dependencies of r-recipes displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.1.4]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-rsample 1.3.2 [required: >=1.3.2]
  │  │  └─ dependencies of r-rsample displayed above
  │  ├─ r-tailor 0.1.0 [required: >=0.1.0]
  │  │  └─ dependencies of r-tailor displayed above
  │  ├─ r-tibble 3.3.1 [required: >=3.1.0]
  │  │  └─ dependencies of r-tibble displayed above
  │  ├─ r-tidyr 1.3.2 [required: >=1.2.0]
  │  │  └─ dependencies of r-tidyr displayed above
  │  ├─ r-tidyselect 1.2.1 [required: >=1.1.2]
  │  │  └─ dependencies of r-tidyselect displayed above
  │  ├─ r-vctrs 0.7.3 [required: >=0.6.1]
  │  │  └─ dependencies of r-vctrs displayed above
  │  ├─ r-withr 3.0.3 [required: any]
  │  │  └─ dependencies of r-withr displayed above
  │  ├─ r-workflows 1.3.0 [required: >=1.3.0]
  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  └─ dependencies of r-base displayed above
  │  │  ├─ r-cli 3.6.6 [required: >=3.3.0]
  │  │  │  └─ dependencies of r-cli displayed above
  │  │  ├─ r-generics 0.1.4 [required: >=0.1.2]
  │  │  │  └─ dependencies of r-generics displayed above
  │  │  ├─ r-glue 1.8.1 [required: >=1.6.2]
  │  │  │  └─ dependencies of r-glue displayed above
  │  │  ├─ r-hardhat 1.4.3 [required: >=1.4.1]
  │  │  │  └─ dependencies of r-hardhat displayed above
  │  │  ├─ r-lifecycle 1.0.5 [required: >=1.0.3]
  │  │  │  └─ dependencies of r-lifecycle displayed above
  │  │  ├─ r-modelenv 0.2.0 [required: >=0.1.0]
  │  │  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  │  │  └─ dependencies of r-base displayed above
  │  │  │  ├─ r-glue 1.8.1 [required: any]
  │  │  │  │  └─ dependencies of r-glue displayed above
  │  │  │  ├─ r-rlang 1.3.0 [required: any]
  │  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  │  ├─ r-tibble 3.3.1 [required: any]
  │  │  │  │  └─ dependencies of r-tibble displayed above
  │  │  │  └─ r-vctrs 0.7.3 [required: any]
  │  │  │     └─ dependencies of r-vctrs displayed above
  │  │  ├─ r-parsnip 1.6.1 [required: >=1.3.0]
  │  │  │  └─ dependencies of r-parsnip displayed above
  │  │  ├─ r-recipes 1.4.0 [required: >=1.1.1]
  │  │  │  └─ dependencies of r-recipes displayed above
  │  │  ├─ r-rlang 1.3.0 [required: >=1.1.0]
  │  │  │  └─ dependencies of r-rlang displayed above
  │  │  ├─ r-sparsevctrs 0.3.6 [required: >=0.2.0]
  │  │  │  └─ dependencies of r-sparsevctrs displayed above
  │  │  ├─ r-tidyselect 1.2.1 [required: >=1.2.0]
  │  │  │  └─ dependencies of r-tidyselect displayed above
  │  │  ├─ r-vctrs 0.7.3 [required: >=0.4.1]
  │  │  │  └─ dependencies of r-vctrs displayed above
  │  │  └─ r-withr 3.0.3 [required: any]
  │  │     └─ dependencies of r-withr displayed above
  │  └─ r-yardstick 1.4.0 [required: >=1.4.0]
  │     ├─ __glibc [required: >=2.17,<3.0.a0]
  │     ├─ libgcc 16.2.0 [required: >=14]
  │     │  └─ dependencies of libgcc displayed above
  │     ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │  └─ dependencies of r-base displayed above
  │     ├─ r-cli 3.6.6 [required: any]
  │     │  └─ dependencies of r-cli displayed above
  │     ├─ r-dplyr 1.2.1 [required: >=1.1.0]
  │     │  └─ dependencies of r-dplyr displayed above
  │     ├─ r-generics 0.1.4 [required: >=0.1.2]
  │     │  └─ dependencies of r-generics displayed above
  │     ├─ r-hardhat 1.4.3 [required: >=1.4.3]
  │     │  └─ dependencies of r-hardhat displayed above
  │     ├─ r-lifecycle 1.0.5 [required: >=1.0.3]
  │     │  └─ dependencies of r-lifecycle displayed above
  │     ├─ r-rlang 1.3.0 [required: >=1.1.4]
  │     │  └─ dependencies of r-rlang displayed above
  │     ├─ r-tibble 3.3.1 [required: any]
  │     │  └─ dependencies of r-tibble displayed above
  │     ├─ r-tidyselect 1.2.1 [required: >=1.2.0]
  │     │  └─ dependencies of r-tidyselect displayed above
  │     ├─ r-vctrs 0.7.3 [required: >=0.5.0]
  │     │  └─ dependencies of r-vctrs displayed above
  │     └─ r-withr 3.0.3 [required: any]
  │        └─ dependencies of r-withr displayed above
  ├─ r-workflows 1.3.0 [required: >=1.3.0]
  │  └─ dependencies of r-workflows displayed above
  ├─ r-workflowsets 1.1.1 [required: >=1.1.1]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  ├─ r-cli 3.6.6 [required: any]
  │  │  └─ dependencies of r-cli displayed above
  │  ├─ r-dplyr 1.2.1 [required: >=1.0.0]
  │  │  └─ dependencies of r-dplyr displayed above
  │  ├─ r-generics 0.1.4 [required: >=0.1.2]
  │  │  └─ dependencies of r-generics displayed above
  │  ├─ r-ggplot2 4.0.3 [required: any]
  │  │  └─ dependencies of r-ggplot2 displayed above
  │  ├─ r-glue 1.8.1 [required: any]
  │  │  └─ dependencies of r-glue displayed above
  │  ├─ r-hardhat 1.4.3 [required: >=1.2.0]
  │  │  └─ dependencies of r-hardhat displayed above
  │  ├─ r-lifecycle 1.0.5 [required: >=1.0.0]
  │  │  └─ dependencies of r-lifecycle displayed above
  │  ├─ r-parsnip 1.6.1 [required: >=1.2.0]
  │  │  └─ dependencies of r-parsnip displayed above
  │  ├─ r-pillar 1.11.1 [required: >=1.7.0]
  │  │  └─ dependencies of r-pillar displayed above
  │  ├─ r-prettyunits 1.2.0 [required: any]
  │  │  └─ dependencies of r-prettyunits displayed above
  │  ├─ r-purrr 1.2.2 [required: any]
  │  │  └─ dependencies of r-purrr displayed above
  │  ├─ r-rlang 1.3.0 [required: >=1.1.0]
  │  │  └─ dependencies of r-rlang displayed above
  │  ├─ r-rsample 1.3.2 [required: >=0.0.9]
  │  │  └─ dependencies of r-rsample displayed above
  │  ├─ r-tibble 3.3.1 [required: >=3.1.0]
  │  │  └─ dependencies of r-tibble displayed above
  │  ├─ r-tidyr 1.3.2 [required: any]
  │  │  └─ dependencies of r-tidyr displayed above
  │  ├─ r-tune 2.1.0 [required: >=1.2.0]
  │  │  └─ dependencies of r-tune displayed above
  │  ├─ r-vctrs 0.7.3 [required: any]
  │  │  └─ dependencies of r-vctrs displayed above
  │  ├─ r-withr 3.0.3 [required: any]
  │  │  └─ dependencies of r-withr displayed above
  │  └─ r-workflows 1.3.0 [required: >=1.1.4]
  │     └─ dependencies of r-workflows displayed above
  └─ r-yardstick 1.4.0 [required: >=1.3.2]
     └─ dependencies of r-yardstick displayed above
r-hexbin==1.28.6
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ libgcc 16.2.0 [required: >=14]
  │  └─ dependencies of libgcc displayed above
  ├─ libgfortran 16.2.0 [required: any]
  │  └─ dependencies of libgfortran displayed above
  ├─ libgfortran5 16.2.0 [required: >=14.3.0]
  │  └─ dependencies of libgfortran5 displayed above
  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  └─ dependencies of r-base displayed above
  └─ r-lattice 0.23_1 [required: any]
     └─ dependencies of r-lattice displayed above
r-rsqlite==3.53.3
  ├─ __glibc [required: >=2.17,<3.0.a0]
  ├─ libcurl 8.22.0 [required: >=8.21.0,<9.0a0]
  │  └─ dependencies of libcurl displayed above
  ├─ libgcc 16.2.0 [required: >=14]
  │  └─ dependencies of libgcc displayed above
  ├─ libstdcxx 16.2.0 [required: >=14]
  │  └─ dependencies of libstdcxx displayed above
  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  └─ dependencies of r-base displayed above
  ├─ r-bit64 4.8.6 [required: any]
  │  └─ dependencies of r-bit64 displayed above
  ├─ r-blob 1.3.0 [required: >=1.2.0]
  │  └─ dependencies of r-blob displayed above
  ├─ r-cpp11 0.5.5 [required: >=0.4.0]
  │  └─ dependencies of r-cpp11 displayed above
  ├─ r-dbi 1.3.0 [required: >=1.2.0]
  │  └─ dependencies of r-dbi displayed above
  ├─ r-memoise 2.0.1 [required: any]
  │  └─ dependencies of r-memoise displayed above
  ├─ r-pkgconfig 2.0.3 [required: any]
  │  └─ dependencies of r-pkgconfig displayed above
  └─ r-rlang 1.3.0 [required: any]
     └─ dependencies of r-rlang displayed above
r-irkernel==1.3.2
  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  └─ dependencies of r-base displayed above
  ├─ r-crayon 1.5.3 [required: any]
  │  └─ dependencies of r-crayon displayed above
  ├─ r-digest 0.6.39 [required: any]
  │  └─ dependencies of r-digest displayed above
  ├─ r-evaluate 1.0.5 [required: >=0.10]
  │  └─ dependencies of r-evaluate displayed above
  ├─ r-irdisplay 1.1 [required: >=0.3.0.9999]
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  └─ r-repr 1.1.7 [required: any]
  │     ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │     │  └─ dependencies of r-base displayed above
  │     ├─ r-base64enc 0.1_6 [required: any]
  │     │  └─ dependencies of r-base64enc displayed above
  │     ├─ r-htmltools 0.5.9 [required: any]
  │     │  └─ dependencies of r-htmltools displayed above
  │     ├─ r-jsonlite 2.0.0 [required: any]
  │     │  └─ dependencies of r-jsonlite displayed above
  │     └─ r-pillar 1.11.1 [required: >=1.4.0]
  │        └─ dependencies of r-pillar displayed above
  ├─ r-jsonlite 2.0.0 [required: >=0.9.6]
  │  └─ dependencies of r-jsonlite displayed above
  ├─ r-pbdzmq 0.3_14 [required: >=0.2_1]
  │  ├─ __glibc [required: >=2.17,<3.0.a0]
  │  ├─ libgcc 16.2.0 [required: >=14]
  │  │  └─ dependencies of libgcc displayed above
  │  ├─ libstdcxx 16.2.0 [required: >=14]
  │  │  └─ dependencies of libstdcxx displayed above
  │  ├─ r-base 4.5.3 [required: >=4.5,<4.6.0a0]
  │  │  └─ dependencies of r-base displayed above
  │  └─ zeromq 4.3.5 [required: >=4.3.5,<4.4.0a0]
  │     └─ dependencies of zeromq displayed above
  ├─ r-repr 1.1.7 [required: >=0.4.99]
  │  └─ dependencies of r-repr displayed above
  └─ r-uuid 1.2_2 [required: any]
     └─ dependencies of r-uuid displayed above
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
  │  │     └─ python 3.13.15 [required: >=3.9]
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
  │  └─ python 3.13.15 [required: >=3.9]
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

## Installed R packages

Via `R -e 'as.data.frame(installed.packages())[,c("Package", "Version")]'`

|Package|Version|
| ----------------------------- | ------------------- |
|askpass|1.2.1|
|assertthat|0.2.1|
|backports|1.5.1|
|base|4.5.3|
|base64enc|0.1-6|
|bit|4.6.0|
|bit64|4.8.6|
|bitops|1.1-0|
|blob|1.3.0|
|brew|1.0-10|
|brio|1.1.5|
|broom|1.0.13|
|bslib|0.12.0|
|cachem|1.1.0|
|callr|3.7.6|
|caret|7.0-1|
|cellranger|1.1.0|
|class|7.3-24|
|cli|3.6.6|
|cliapp|0.1.2|
|clipr|0.8.1|
|clock|0.7.4|
|codetools|0.2-20|
|colorspace|2.1-3|
|commonmark|2.0.0|
|compiler|4.5.3|
|conflicted|1.2.0|
|cpp11|0.5.5|
|crayon|1.5.3|
|credentials|2.0.3|
|curl|8.0.0|
|data.table|1.18.6.1|
|datasets|4.5.3|
|DBI|1.3.0|
|dbplyr|2.6.0|
|desc|1.4.3|
|devtools|2.5.2|
|diagram|1.6.5|
|dials|1.4.4|
|DiceDesign|1.10|
|diffobj|0.3.9|
|digest|0.6.39|
|downlit|0.4.5|
|dplyr|1.2.1|
|dtplyr|1.3.3|
|e1071|1.7-17|
|ellipsis|0.3.3|
|evaluate|1.0.5|
|fansi|1.0.7|
|farver|2.1.2|
|fastmap|1.2.0|
|filelock|1.0.3|
|fontawesome|0.5.3|
|forcats|1.0.1|
|foreach|1.5.2|
|forecast|9.0.2|
|fracdiff|1.5-4|
|fs|2.1.0|
|furrr|0.4.0|
|future|1.76.0|
|future.apply|1.20.2|
|gargle|1.6.1|
|GauPro|0.2.17|
|generics|0.1.4|
|gert|2.4.1|
|ggplot2|4.0.3|
|gh|1.6.1|
|gitcreds|0.1.2|
|globals|0.19.1|
|glue|1.8.1|
|googledrive|2.1.2|
|googlesheets4|1.1.2|
|gower|1.0.2|
|graphics|4.5.3|
|grDevices|4.5.3|
|grid|4.5.3|
|gtable|0.3.6|
|hardhat|1.4.3|
|haven|2.5.5|
|hexbin|1.28.6|
|highr|0.12|
|hms|1.1.4|
|htmltools|0.5.9|
|htmlwidgets|1.6.4|
|httpuv|1.6.17|
|httr|1.4.9|
|httr2|1.3.0|
|ids|1.0.1|
|infer|1.1.0|
|ini|0.3.1|
|ipred|0.9-15|
|IRdisplay|1.1|
|IRkernel|1.3.2|
|isoband|0.3.0|
|iterators|1.0.14|
|jquerylib|0.1.4|
|jsonlite|2.0.0|
|KernSmooth|2.23-27|
|knitr|1.52|
|labeling|0.4.3|
|later|1.4.8|
|lattice|0.23-1|
|lava|1.9.3|
|lbfgs|1.2.1.2|
|lifecycle|1.0.5|
|listenv|1.0.0|
|lmtest|0.9-40|
|lpSolve|5.6.23|
|lubridate|1.9.5|
|magrittr|2.0.5|
|MASS|7.3-66|
|Matrix|1.7-6|
|memoise|2.0.1|
|methods|4.5.3|
|mime|0.13|
|miniUI|0.1.2|
|mixopt|0.1.3|
|modeldata|1.6.0|
|modelenv|0.2.0|
|ModelMetrics|1.2.2.2|
|modelr|0.1.11|
|munsell|0.5.1|
|nlme|3.1-170|
|nnet|7.3-21|
|numDeriv|2016.8-1.1|
|nycflights13|1.0.2|
|openssl|2.4.2|
|otel|0.2.0|
|pak|0.11.1|
|parallel|4.5.3|
|parallelly|1.48.0|
|parsnip|1.6.1|
|patchwork|1.3.2|
|pbdZMQ|0.3-14|
|pillar|1.11.1|
|pkgbuild|1.4.8|
|pkgcache|2.2.4|
|pkgconfig|2.0.3|
|pkgdown|2.2.1|
|pkgload|1.5.3|
|plyr|1.8.9|
|praise|1.0.0|
|prettycode|1.1.0|
|prettyunits|1.2.0|
|pROC|1.19.1|
|processx|3.9.0|
|prodlim|2026.03.11|
|profvis|0.4.0|
|progress|1.2.3|
|progressr|1.0.0|
|promises|1.5.0|
|proxy|0.4-29|
|ps|1.9.3|
|purrr|1.2.2|
|quadprog|1.5-8|
|quantmod|0.4.29|
|R6|2.6.1|
|ragg|1.5.2|
|randomForest|4.7-1.2|
|rappdirs|0.3.4|
|rcmdcheck|1.4.0|
|RColorBrewer|1.1-3|
|Rcpp|1.1.2|
|RcppArmadillo|15.6.0-1|
|RCurl|1.98-1.19|
|rdtools|0.1.0|
|readr|2.2.0|
|readxl|1.5.0.1|
|recipes|1.4.0|
|rematch|2.0.0|
|rematch2|2.1.2|
|repr|1.1.7|
|reprex|2.1.1|
|reshape2|1.4.5|
|rlang|1.3.0|
|rmarkdown|2.32|
|RODBC|1.3-26.3|
|roxygen2|8.1.0|
|rpart|4.1.27|
|rprojroot|2.1.1|
|rsample|1.3.2|
|RSQLite|3.53.3|
|rstudioapi|0.19.0|
|rversions|3.0.0|
|rvest|1.0.5|
|S7|0.2.2|
|sass|0.4.10|
|scales|1.4.0|
|selectr|0.6-0|
|sessioninfo|1.2.4|
|sfd|0.1.0|
|shape|1.4.6.1|
|shiny|1.14.0|
|slider|0.3.3|
|sourcetools|0.1.7-2|
|sparsevctrs|0.3.6|
|splines|4.5.3|
|splitfngr|0.1.2|
|SQUAREM|2026.1|
|stats|4.5.3|
|stats4|4.5.3|
|stringi|1.8.9|
|stringr|1.6.0|
|survival|3.8-12|
|sys|3.4.3|
|systemfonts|1.3.2|
|tailor|0.1.0|
|tcltk|4.5.3|
|testthat|3.3.2|
|textshaping|1.0.5|
|tibble|3.3.1|
|tidymodels|1.4.1|
|tidyr|1.3.2|
|tidyselect|1.2.1|
|tidyverse|2.0.0|
|timechange|0.4.0|
|timeDate|4052.112|
|tinytex|0.60|
|tools|4.5.3|
|tseries|0.10-63|
|TTR|0.24.4|
|tune|2.1.0|
|tzdb|0.5.0|
|urca|1.3-4|
|urlchecker|2.0.0|
|usethis|3.2.1|
|utf8|1.2.6|
|utils|4.5.3|
|uuid|1.2-2|
|vctrs|0.7.3|
|viridisLite|0.4.3|
|vroom|1.7.1|
|waldo|0.6.2|
|warp|0.2.3|
|whisker|0.4.1|
|withr|3.0.3|
|workflows|1.3.0|
|workflowsets|1.1.1|
|xfun|0.60|
|xml2|1.6.0|
|xopen|1.0.1|
|xtable|1.8-8|
|xts|0.14.3|
|yaml|2.3.12|
|yardstick|1.4.0|
|zip|3.0.2|
|zoo|1.9-0|


