<?

class ConfiguracaoSEI extends InfraConfiguracao  {

  private static $instance = null;

  public static function getInstance(){
    if (ConfiguracaoSEI::$instance == null) {
      ConfiguracaoSEI::$instance = new ConfiguracaoSEI();
    }
    return ConfiguracaoSEI::$instance;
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
    $seiUrl = rtrim($this->env('SEI_BASE_URL', 'http://localhost:8080/sei'), '/');
    $sipUrl = rtrim($this->env('SIP_BASE_URL', 'http://localhost:8080/sip'), '/');

    return array(

        'SEI' => array(
            'URL' => $seiUrl,
            'Producao' => $this->envBool('SEI_PRODUCTION', false),
            'RepositorioArquivos' => $this->env('SEI_REPOSITORY_PATH', '/dados')),

        'PaginaSEI' => array(
            'NomeSistema' => $this->env('SEI_SYSTEM_NAME', 'SEI'),
            'NomeSistemaComplemento' => $this->env('SEI_SYSTEM_COMPLEMENT', ''),
            'LogoMenu' => ''),

        'SessaoSEI' => array(
            'SiglaOrgaoSistema' => $this->env('SEI_ORG', 'ABC'),
            'SiglaSistema' => 'SEI',
            'PaginaLogin' => $sipUrl . '/login.php',
            'SipWsdl' => $sipUrl . '/controlador_ws.php?servico=wsdl',
            'https' => $this->envBool('SEI_HTTPS', false)),

        'BancoSEI'  => array(
            'Servidor' => $this->env('SEI_DB_HOST', 'db'),
            'Porta' => $this->env('SEI_DB_PORT', '3306'),
            'Banco' => $this->env('SEI_DB_NAME', 'sei'),
            'Usuario' => $this->env('SEI_DB_USER', 'sei'),
            'Senha' => $this->env('SEI_DB_PASSWORD', 'sei'),
            'Tipo' => $this->env('SEI_DB_TYPE', 'MySql')),

        'CacheSEI' => array(
            'Servidor' => $this->env('MEMCACHED_HOST', 'memcached'),
            'Porta' => $this->env('MEMCACHED_PORT', '11211')),

        'JODConverter' => array('Servidor' => $this->env('JODCONVERTER_URL', 'http://jodconverter:8080/converter/service')),

        'Edoc' => array('Servidor' => $this->env('EDOC_URL', 'http://edoc')),

        'Solr' => array(
            'Servidor' => $this->env('SOLR_URL', 'http://solr:8983/solr'),
            'CoreProtocolos' => $this->env('SOLR_CORE_PROTOCOLOS', 'sei-protocolos'),
            'CoreBasesConhecimento' => $this->env('SOLR_CORE_BASES', 'sei-bases-conhecimento'),
            'CorePublicacoes' => $this->env('SOLR_CORE_PUBLICACOES', 'sei-publicacoes')),

        'HostWebService' => array(
            'Edoc' => array($this->env('EDOC_HOST', 'edoc')),
            'Sip' => array($this->env('SIP_HOST', 'localhost')),
            'Publicacao' => array(),
            'Ouvidoria' => array(),
        ),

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
