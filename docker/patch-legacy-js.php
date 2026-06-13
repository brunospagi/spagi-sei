<?php

$files = array(
    '/opt/infra/infra_js/jquery/jquery-1.10.2.min.js',
    '/opt/infra/infra_js/jquery/jquery-1.12.4.min.js',
    '/opt/infra/infra_js/jquery/jquery-ui-1.11.1/jquery-ui.min.js',
    '/opt/infra/infra_js/InfraAjax.js',
    '/opt/infra/infra_js/InfraTabelaDinamica.js',
    '/opt/infra/infra_js/InfraUpload.js',
    '/opt/infra/infra_js/InfraUtil.js',
);

$replacements = array(
    'scroll unload click' => 'scroll pagehide click',
    '"blur focus focusin focusout load resize scroll unload click' => '"blur focus focusin focusout load resize scroll pagehide click',
    'addEventListener("unload"' => 'addEventListener("pagehide"',
    "addEventListener('unload'" => "addEventListener('pagehide'",
    'attachEvent("onunload"' => 'attachEvent("onpagehide"',
    "attachEvent('onunload'" => "attachEvent('onpagehide'",
    'beforeunload' => 'pagehide',
    '.on("beforeunload"' => '.on("pagehide"',
    ".on('beforeunload'" => ".on('pagehide'",
    'beforeunload:function()' => 'pagehide:function()',
);

$patchedFiles = 0;

foreach ($files as $file) {
    if (!is_file($file)) {
        continue;
    }

    $content = file_get_contents($file);
    $patched = str_replace(array_keys($replacements), array_values($replacements), $content);

    if ($patched !== $content) {
        file_put_contents($file, $patched);
        $patchedFiles++;
    }
}

if ($patchedFiles === 0) {
    fwrite(STDERR, "Nenhum patch de unload aplicado.\n");
    exit(1);
}
