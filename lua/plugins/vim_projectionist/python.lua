return {
    activation = 'pyproject.toml|Pipfile|requirements.txt|main.py|setup.py|app/&tests/',
    config = {
        ['test/**/test_*.py'] = { type = "test", alternate = { "app/{}.py", "src/{}.py" } },
        ['test/*_test.py'] = { type = "test", alternate = { "app/{}.py", "src/{}.py" } },
        ['tests/**/test_*.py'] = { type = "test", alternate = { "app/{}.py", "src/{}.py" } },
        ['tests/*_test.py'] = { type = "test", alternate = { "app/{}.py", "src/{}.py" } },
        ['src/*_test.py'] = { type = "type", alternate = { "src/{}.py" } },
        ['src/**/test_*.py'] = { type = "type", alternate = { "src/{}.py" } },
        ['app/*_test.py'] = { type = "type", alternate = { "app/{}.py" } },
        ['app/**/test_*.py'] = { type = "type", alternate = { "app/{}.py" } },
        ['app/*.py'] = {
            type = "source",
            alternate = {
                "app/{}_test.py",
                "app/test_{}.py",
                "app/{dirname}/{basename}_test.py",
                "app/{dirname}/test_{basename}.py",
                "test/{dirname}/{basename}_test.py",
                "test/{dirname}/test_{basename}.py",
                "tests/{dirname}/{basename}_test.py",
                "tests/{dirname}/test_{basename}.py",
            }
        },
        ['app/**/*.py'] = {
            type = "source",
            alternate = {
                "app/{dirname}/{basename}_test.py",
                "app/{dirname}/test_{basename}.py",
                "test/{dirname}/{basename}_test.py",
                "test/{dirname}/test_{basename}.py",
                "tests/{dirname}/{basename}_test.py",
                "tests/{dirname}/test_{basename}.py",
            }
        },
        ['src/*.py'] = {
            type = "source",
            alternate = {
                "src/{}_test.py",
                "src/test_{}.py",
                "src/{dirname}/{basename}_test.py",
                "src/{dirname}/test_{basename}.py",
                "test/{dirname}/{basename}_test.py",
                "test/{dirname}/test_{basename}.py",
                "tests/{dirname}/{basename}_test.py",
                "tests/{dirname}/test_{basename}.py",
            }
        },
        ['src/**/*.py'] = {
            type = "source",
            alternate = {
                "src/{dirname}/{basename}_test.py",
                "src/{dirname}/test_{basename}.py",
                "test/{dirname}/{basename}_test.py",
                "test/{dirname}/test_{basename}.py",
                "tests/{dirname}/{basename}_test.py",
                "tests/{dirname}/test_{basename}.py",
            }
        },
    }
}
