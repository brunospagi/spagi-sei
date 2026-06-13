<?

class ConfiguracaoSip extends InfraConfiguracao  {

  private static $instance = null;

  public static function getInstance(){
    if (ConfiguracaoSip::$instance == null) {
      ConfiguracaoSip::$instance = new ConfiguracaoSip();
    }
    return ConfiguracaoSip::$instance;
  }

  private function env($nome, $padrao = ''){
    $valor = getenv($nome);
    return $valor === false ? $padrao : $valor;
  }

  private function envBool($nome, $padrao = false){
    $valor = getenv($nome);
    if ($valor === false || $valor === '') {
      return $padrao;
    }
    return in_array(strtolower($valor), array('1', 'true', 'yes', 'sim'), true);
  }

  public function getArrConfiguracoes(){
    $sipUrl = rtrim($this->env('SIP_BASE_URL', 'http://localhost:8080/sip'), '/');

    return array(
        'Sip' => array(
            'URL' => $sipUrl,
            'Producao' => $this->envBool('SIP_PRODUCTION', false)),

        'PaginaSip' => array('NomeSistema' => $this->env('SIP_SYSTEM_NAME', 'SIP')),

        'SessaoSip' => array(
            'SiglaOrgaoSistema' => $this->env('SEI_ORG', 'ABC'),
            'SiglaSistema' => 'SIP',
            'PaginaLogin' => $sipUrl . '/login.php',
            'SipWsdl' => $sipUrl . '/controlador_ws.php?servico=wsdl',
            'https' => $this->envBool('SIP_HTTPS', false)),

        'BancoSip'  => array(
            'Servidor' => $this->env('SIP_DB_HOST', 'db'),
            'Porta' => $this->env('SIP_DB_PORT', '3306'),
            'Banco' => $this->env('SIP_DB_NAME', 'sip'),
            'Usuario' => $this->env('SIP_DB_USER', 'sip'),
            'Senha' => $this->env('SIP_DB_PASSWORD', 'sip'),
            'Tipo' => $this->env('SIP_DB_TYPE', 'MySql')),

        'CacheSip' => array(
            'Servidor' => $this->env('MEMCACHED_HOST', 'memcached'),
            'Porta' => $this->env('MEMCACHED_PORT', '11211')),

        'HostWebService' => array(
            'Replicacao' => array($this->env('REPLICACAO_HOST', '')),
            'Pesquisa' => array($this->env('PESQUISA_HOST', 'localhost')),
            'Autenticacao' => array($this->env('AUTENTICACAO_HOST', 'localhost'))),

        'InfraMail' => array(
            'Tipo' => $this->env('MAIL_TYPE', '1'),
            'Servidor' => $this->env('MAIL_HOST', 'localhost'),
            'Porta' => $this->env('MAIL_PORT', '25'),
            'Codificacao' => '8bit',
            'MaxDestinatarios' => 999,
            'MaxTamAnexosMb' => 999,
            'Seguranca' => $this->env('MAIL_SECURITY', ''),
            'Autenticar' => $this->envBool('MAIL_AUTH', false),
            'Usuario' => $this->env('MAIL_USER', ''),
            'Senha' => $this->env('MAIL_PASSWORD', ''),
            'Protegido' => $this->env('MAIL_PROTECTED_TO', '')
        )
    );
  }
}
