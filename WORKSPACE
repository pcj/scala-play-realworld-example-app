workspace(name = "scala_play_realworld_example_app")

# gazelle:repository_macro go_repositories.bzl%go_repositories

# ------------------------------------------------

local_repository(
    name = "build_stack_scala_gazelle",
    path = "/Users/pcj/go/src/github.com/stackb/scala-gazelle",
)

# ------------------------------------------------

load("@build_stack_scala_gazelle//quickstart:repositories.bzl", "repositories")

repositories()

# ------------------------------------------------

load("@build_stack_scala_gazelle//quickstart:setup.bzl", "setup")

setup()

# ------------------------------------------------

load("@build_stack_scala_gazelle//quickstart:install.bzl", "install")

install()

# ------------------------------------------------

load("@rules_jvm_external//:defs.bzl", "maven_install")

maven_install(
    name = "maven",
    artifacts = [
        "com.lihaoyi:mill-contrib-bloop_2.13:0.11.7",
        "org.jsoup:jsoup:1.17.2",
        "com.eed3si9n.jarjarabrams:jarjar-abrams-core_2.13:1.9.0",
        "io.github.alexarchambault:data-class_2.13:0.2.6",
    ],
    fetch_javadoc = False,
    fetch_sources = False,
    generate_compat_repositories = True,
    maven_install_json = "@//:maven_install.json",
    repositories = [
        "https://repo.maven.apache.org/maven2/",
    ],
    use_credentials_from_home_netrc_file = True,
    version_conflict_policy = "pinned",
)

load("@maven//:compat.bzl", "compat_repositories")
load("@maven//:defs.bzl", "pinned_maven_install")

compat_repositories()

pinned_maven_install()
