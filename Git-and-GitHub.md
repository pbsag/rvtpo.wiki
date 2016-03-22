The RVTPO model files are distributed and improved using [GitHub](https://training.github.com/classes/introduction/).

GitHub has two types of repositories: public and private. Code on public repositories may be downloaded by anyone, and any GitHub user can file issues or follow discussions related to the model software. Code in private repositories is only accessible by specific GitHub members who have been given access.

There are two methods of retrieving the RVTPO model files:

  1. The [Releases](https://github.com/pbsag/rvtpo/releases) page contains versions of the model at specific points of completion, and users can download the model at those points. See the note about `git lfs` below.
  2. Users may clone the entire repository and its history directly from GitHub using [`git`](https://git-scm.com/download/win). Open the `git-bash` application, navigate to the folder where you wish to install the model, and enter

  ```sh
  git clone https://github.com/pbsag/rvtpo
  ```

  You may be prompted for your GitHub user name and password if the repository is private.
  
## git-lfs
The model files [include a complete R installation](R-Modules.md). Rather than track the 18,000 individual files, the installation is zipped in the repository at [`R/R.zip`](https://github.com/pbsag/rvtpo/blob/master/R/R.zip). This file is too large to be stored on GitHub, however, so we use [`git-lfs`](https://git-lfs.github.com).

Users who choose option 1 above will therefore need to download the R installation separately with the [release](https://github.com/pbsag/rvtpo/releases) source code, and place it in the `R/` directory. Users who choose option 2 will need to install `git-lfs` prior to cloning the repository.

Both users will need to unzip the `R/R.zip` directory. The folder should look like this:

![`R/` directory after unzipping.](images/r_dir.png)

As a note, `git-lfs` will try to use a credential manager that may be disabled in some institutional environments. If you encounter an error such as
```sh
error: external filter git-lfs smudge %f failed 2
error: external filter git-lfs smudge %f failed
fatal: "REPO/URL/": smudge filter lfs failed
```
it may be that `git-lfs` cannot find the proper GitHub credentials. This problem can often be resolved by cloning the repository using your GitHub username in the URL:
```sh
git clone https://username@github.com/pbsag/rvtpo
```