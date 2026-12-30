
{ pkgs, lib, ... }:

let
  words = pkgs.writeText "english-words.txt" ''
    improve|улучшать|I want to improve my English.
    require|требовать|This task requires more time.
    available|доступный|Is this option available?
    remove|удалять|Please remove this file.
    enable|включать|Enable the feature in settings.
    disable|отключать|You can disable this option.
    decide|решать|I decided to learn something new.
    avoid|избегать|Try to avoid making mistakes.
    achieve|достигать|You can achieve anything with practice.
    borrow|брать взаймы|Can I borrow your laptop?
    although|хотя|Although it was difficult, I finished it.
    provide|предоставлять|We provide technical support.
    recently|недавно|I recently bought a new keyboard.
    curious|любопытный|I am curious about this technology.
    afford|позволить себе|I can't afford a new computer.
    issue|проблема|There is an issue with my internet.
    purpose|цель|What is the purpose of this application?
    reliable|надёжный|This is a reliable solution.
    suggest|предлагать|Can you suggest something better?
    entire|весь, целый|I spent the entire day working.
    eventually|в конце концов|Eventually, everything worked.
    probably|вероятно|It will probably rain tomorrow.
    actually|на самом деле|Actually, I don't know the answer.
    instead|вместо этого|Let's use this option instead.
    enough|достаточно|I don't have enough time.
    nearly|почти|I nearly forgot about the meeting.
    suddenly|внезапно|Suddenly, the computer turned off.
    somehow|как-нибудь|We need to fix it somehow.
    unless|если не|Don't change anything unless necessary.
    whether|ли|I don't know whether it works.
    despite|несмотря на|Despite the problems, we succeeded.
    however|однако|However, there is another solution.
    therefore|следовательно|The service failed, therefore I restarted it.
    perhaps|возможно|Perhaps we should try again.
    behave|вести себя|The application behaves strangely.
    realize|осознавать|I didn't realize that.
    expect|ожидать|I didn't expect this result.
    depend|зависеть|It depends on your configuration.
    happen|случаться|What happened to my computer?
    prefer|предпочитать|I prefer using Linux.
    remember|помнить|Remember to save your changes.
    forget|забывать|Don't forget to update your system.
    explain|объяснять|Can you explain how it works?
    describe|описывать|Please describe the problem.
    discover|обнаруживать|I discovered a new application.
    wonder|задаваться вопросом|I wonder how this works.
    recognize|узнавать|I recognize this command.
    consider|рассматривать|We should consider another option.
    continue|продолжать|Let's continue working.
    remain|оставаться|Only a few minutes remain.
    appear|появляться|A new window appeared.
    disappear|исчезать|The error disappeared after reboot.
    accomplish|выполнять, достигать|I want to accomplish more this year.
    acknowledge|признавать, подтверждать|We should acknowledge the problem.
    adequate|достаточный, подходящий|This solution is adequate for now.
    adjust|регулировать, настраивать|Adjust the settings to your needs.
    alternative|альтернатива|We need an alternative solution.
    anticipate|предвидеть, ожидать|I didn't anticipate this problem.
    apparent|очевидный|The reason is not apparent.
    approach|подход|Let's try a different approach.
    assumption|предположение|That's just an assumption.
    attempt|попытка|It was my first attempt.
    aware|осведомлённый|Are you aware of this issue?
    capability|возможность, способность|This device has limited capabilities.
    circumstance|обстоятельство|It depends on the circumstances.
    consequence|последствие|Every action has a consequence.
    consistent|последовательный, стабильный|Try to be consistent with your learning.
    considerable|значительный|It requires considerable effort.
    convenient|удобный|This solution is very convenient.
    crucial|решающий, крайне важный|Backups are crucial for security.
    demonstrate|демонстрировать|Let me demonstrate how it works.
    determine|определять|We need to determine the cause.
    efficient|эффективный|This method is more efficient.
    emphasize|подчёркивать|I want to emphasize this point.
    establish|устанавливать, создавать|We need to establish a connection.
    estimate|оценивать|Can you estimate the time?
    evidence|доказательство|There is no evidence of an error.
    exceed|превышать|The process exceeded the memory limit.
    expand|расширять|We plan to expand the project.
    expose|раскрывать|This setting may expose your system.
    feature|особенность, функция|This feature is very useful.
    flexible|гибкий|NixOS provides a flexible configuration system.
    fundamental|основополагающий|This is a fundamental concept.
    furthermore|более того|Furthermore, the application is free.
    identify|определять|Identify the source of the problem.
    impact|влияние|This change will have a big impact.
    implement|реализовывать, внедрять|We need to implement this feature.
    indicate|указывать|The error message indicates a problem.
    inevitable|неизбежный|Some mistakes are inevitable.
    obtain|получать|You need to obtain permission first.
    occur|происходить|An unexpected error occurred.
    overcome|преодолевать|You can overcome this difficulty.
    particular|конкретный, определённый|I have a particular question.
    potential|потенциал, потенциальный|This project has great potential.
    previous|предыдущий|Return to the previous version.
    priority|приоритет|Security is our top priority.
    relevant|актуальный|This information is relevant.
    significant|значительный|There is a significant difference.
    straightforward|простой, понятный|The installation process is straightforward.
    sufficient|достаточный|This amount should be sufficient.
    tendency|тенденция, склонность|I have a tendency to overthink.
    thorough|тщательный|Perform a thorough check.
    throughout|на протяжении|The problem occurred throughout the system.
    whereas|тогда как|Linux is flexible, whereas some systems are restrictive.
    worthwhile|стоящий усилий|Learning English is worthwhile.
    appreciate|ценить, быть благодарным|I really appreciate your help.
    apologize|извиняться|I apologize for the inconvenience.
    recommend|рекомендовать|I recommend trying this application.
    mention|упоминать|He didn't mention this problem.
    agree|соглашаться|I completely agree with you.
    disagree|не соглашаться|I respectfully disagree.
    convince|убеждать|You convinced me to try Linux.
    admit|признавать|I have to admit that I was wrong.
    complain|жаловаться|He always complains about updates.
    remind|напоминать|Please remind me tomorrow.
    interrupt|перебивать|Sorry to interrupt you.
    respond|отвечать, реагировать|Please respond as soon as possible.
    reply|отвечать|I will reply later.
    request|запрашивать|I would like to request access.
    clarify|прояснять, уточнять|Could you clarify this point?
    misunderstand|неправильно понимать|I think you misunderstood me.
    communicate|общаться|We need to communicate better.
    discuss|обсуждать|Let's discuss this problem.
    support|поддерживать|Thank you for supporting me.
    encourage|ободрять, мотивировать|My friends encourage me to learn.
    trust|доверять|I trust your decision.
    respect|уважать|I respect your opinion.
    honestly|честно говоря|Honestly, I don't understand.
    exactly|именно, точно|That's exactly what I wanted.
    definitely|определённо|I will definitely try it.
    obviously|очевидно|Obviously, something went wrong.
    apparently|по всей видимости|Apparently, the server is down.
    basically|в основном, по сути|Basically, everything works.
    unfortunately|к сожалению|Unfortunately, I cannot help today.
    fortunately|к счастью|Fortunately, everything is fine.
    immediately|немедленно|Please restart the service immediately.
    gradually|постепенно|My English is gradually improving.
    frequently|часто|I frequently use the terminal.
    rarely|редко|I rarely use Windows.
    currently|в настоящее время|I am currently working on a project.
    previously|ранее|I previously used another distribution.
    otherwise|иначе|Save your changes, otherwise you may lose them.
    anyway|в любом случае|Anyway, let's continue.
    indeed|действительно|Indeed, this is a useful feature.
    rather|скорее, довольно|I would rather use Linux.
    quite|довольно, вполне|This is quite interesting.
    barely|едва|I can barely hear you.
    roughly|приблизительно|It takes roughly ten minutes.
    approximately|приблизительно|The file is approximately 2 GB.
    execute|выполнять|Execute this command in the terminal.
    directory|каталог, директория|Open the configuration directory.
    permission|разрешение, права доступа|You don't have permission to access this file.
    ownership|владение, принадлежность|Check the file ownership.
    process|процесс|This process is using too much memory.
    package|пакет|Install the required package.
    dependency|зависимость|This package has several dependencies.
    repository|репозиторий|Clone the repository from GitHub.
    branch|ветка|Create a new Git branch.
    commit|коммит, фиксация изменений|Commit your changes before leaving.
    merge|объединять|Merge these two branches.
    deploy|развёртывать|Deploy the application to the server.
    build|собирать|Build the project from source.
    compile|компилировать|Compile the program using GCC.
    install|устанавливать|Install the latest version.
    uninstall|удалять программу|Uninstall the unnecessary package.
    update|обновлять|Update your system regularly.
    upgrade|обновлять до новой версии|Upgrade all installed packages.
    configuration|конфигурация, настройка|Check your system configuration.
    environment|окружение, среда|Set up the development environment.
    variable|переменная|Define a new environment variable.
    argument|аргумент|Pass an argument to the script.
    parameter|параметр|Change the function parameter.
    function|функция|Create a reusable function.
    output|вывод, результат|Check the command output.
    input|ввод|The program expects user input.
    source|исходный код, источник|Read the source code.
    binary|исполняемый файл|Download the binary file.
    script|скрипт|Run the installation script.
    shell|командная оболочка|Zsh is my default shell.
    terminal|терминал|Open a new terminal window.
    command|команда|Run this command as root.
    option|параметр, опция|Change this command option.
    flag|флаг|Add the verbose flag.
    redirect|перенаправлять|Redirect the output to another file.
    append|добавлять в конец|Append this line to the configuration.
    overwrite|перезаписывать|This command will overwrite the file.
    backup|резервная копия|Create a backup before editing.
    restore|восстанавливать|Restore the previous configuration.
    locate|находить местоположение|Locate the configuration file.
    search|искать|Search for the package in the repository.
    retrieve|получать, извлекать|Retrieve the latest version.
    fetch|загружать, получать|Fetch the latest changes from Git.
    extract|извлекать|Extract the archive into this directory.
    archive|архив|Create an archive of your files.
    mount|монтировать|Mount the external drive.
    unmount|размонтировать|Unmount the USB drive safely.
    filesystem|файловая система|Check the filesystem permissions.
    symlink|символическая ссылка|Create a symlink to the directory.
    executable|исполняемый|Make the script executable.
    persistent|постоянный, сохраняющийся|Make this configuration persistent.
    temporary|временный|This is only a temporary solution.
    deprecated|устаревший, не рекомендуемый|This option is deprecated.
    compatible|совместимый|This package is compatible with NixOS.
    implementation|реализация|Check the implementation of this function.
    syntax|синтаксис|There is a syntax error in your file.
    structure|структура|Understand the project structure.
    instance|экземпляр|Create another instance of the service.
    resource|ресурс|The application consumes too many resources.
    maintain|поддерживать|Maintain your configuration regularly.
    troubleshoot|устранять неполадки|Troubleshoot the network connection.
    resolve|решать, устранять|Resolve the dependency conflict.
    override|переопределять|Override the default configuration.
    inherit|наследовать|Inherit the default settings.
    generate|генерировать|Generate a new configuration file.
    evaluate|вычислять, оценивать|Evaluate the Nix expression.
    rebuild|пересобирать|Rebuild the system after changing the config.
    rollback|откатывать|Rollback to the previous generation.
    immutable|неизменяемый|NixOS uses an immutable approach.
  '';
in
{
programs.zsh.initContent = lib.mkAfter ''
  typeset -g POWERLEVEL9K_INSTANT_PROMPT=quiet

  function english_of_the_day() {
    local en ru example

    IFS='|' read -r en ru example < <(${pkgs.coreutils}/bin/shuf -n 1 ${words})

    print -P "\n%F{green}╭── ENGLISH OF THE DAY ─────────────────╮%f"
    print -P "%F{green}│%f  %F{cyan}%B$en%b%f"
    print -P "%F{green}│%f  %F{yellow}$ru%f"
    print -P "%F{green}│%f"
    print -P "%F{green}│%f  %F{white}$example%f"
    print -P "%F{green}╰───────────────────────────────────────╯%f\n"
  }

  english_of_the_day
'';
}
