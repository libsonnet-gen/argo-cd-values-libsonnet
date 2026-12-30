{
  applicationSet: {
    certificate: {
      issuer: {
        // Certificate issuer group. Set if using an external issuer. Eg. `cert-manager.io`
        //
        // Default: `""`
        withGroup(group): { applicationSet+: { certificate+: { issuer+: { group: group } } } },
        // Certificate issuer kind. Either `Issuer` or `ClusterIssuer`
        //
        // Default: `""`
        withKind(kind): { applicationSet+: { certificate+: { issuer+: { kind: kind } } } },
        // Certificate issuer name. Eg. `letsencrypt`
        //
        // Default: `""`
        withName(name): { applicationSet+: { certificate+: { issuer+: { name: name } } } },
      },
      // Transforms each element using the function f.
      mapAdditionalHosts(f): { applicationSet+: { certificate+: { additionalHosts: std.map(f, super.additionalHosts) } } },
      privateKey: {
        // Algorithm used to generate certificate private key. One of: `RSA`, `Ed25519` or `ECDSA`
        //
        // Default: `"RSA"`
        withAlgorithm(algorithm): { applicationSet+: { certificate+: { privateKey+: { algorithm: algorithm } } } },
        // The private key cryptography standards (PKCS) encoding for private key. Either: `PCKS1` or `PKCS8`
        //
        // Default: `"PKCS1"`
        withEncoding(encoding): { applicationSet+: { certificate+: { privateKey+: { encoding: encoding } } } },
        // Rotation policy of private key when certificate is re-issued. Either: `Never` or `Always`
        //
        // Default: `"Never"`
        withRotationPolicy(rotationPolicy): { applicationSet+: { certificate+: { privateKey+: { rotationPolicy: rotationPolicy } } } },
        // Key bit size of the private key. If algorithm is set to `Ed25519`, size is ignored.
        //
        // Default: `2048`
        withSize(size): { applicationSet+: { certificate+: { privateKey+: { size: size } } } },
      },
      // Certificate Subject Alternate Names (SANs)
      withAdditionalHosts(additionalHosts): { applicationSet+: { certificate+: { additionalHosts: if std.isArray(v=additionalHosts) then additionalHosts else [additionalHosts] } } },
      // Certificate Subject Alternate Names (SANs)
      //
      // **Note:** This function appends passed data to existing values
      withAdditionalHostsMixin(additionalHosts): { applicationSet+: { certificate+: { additionalHosts+: if std.isArray(v=additionalHosts) then additionalHosts else [additionalHosts] } } },
      // Annotations to be applied to the ApplicationSet Certificate
      withAnnotations(annotations): { applicationSet+: { certificate+: { annotations: annotations } } },
      // Annotations to be applied to the ApplicationSet Certificate
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { applicationSet+: { certificate+: { annotations+: annotations } } },
      // Certificate primary domain (commonName) (default: `""` (defaults to global.domain))
      //
      // Default: `""`
      withDomain(domain): { applicationSet+: { certificate+: { domain: domain } } },
      // The requested 'duration' (i.e. lifetime) of the certificate. (default: `""` (defaults to 2160h = 90d if not specified))
      //
      // Default: `""`
      withDuration(duration): { applicationSet+: { certificate+: { duration: duration } } },
      // Deploy a Certificate resource (requires cert-manager)
      //
      // Default: `false`
      withEnabled(enabled): { applicationSet+: { certificate+: { enabled: enabled } } },
      withIssuer(issuer): { applicationSet+: { certificate+: { issuer: issuer } } },
      // **Note:** This function merges passed data with existing values
      withIssuerMixin(issuer): { applicationSet+: { certificate+: { issuer+: issuer } } },
      withPrivateKey(privateKey): { applicationSet+: { certificate+: { privateKey: privateKey } } },
      // **Note:** This function merges passed data with existing values
      withPrivateKeyMixin(privateKey): { applicationSet+: { certificate+: { privateKey+: privateKey } } },
      // How long before the expiry a certificate should be renewed. (default: `""` (defaults to 360h = 15d if not specified))
      //
      // Default: `""`
      withRenewBefore(renewBefore): { applicationSet+: { certificate+: { renewBefore: renewBefore } } },
    },
    containerPorts: {
      // Metrics container port
      //
      // Default: `8080`
      withMetrics(metrics): { applicationSet+: { containerPorts+: { metrics: metrics } } },
      // Probe container port
      //
      // Default: `8081`
      withProbe(probe): { applicationSet+: { containerPorts+: { probe: probe } } },
      // Webhook container port
      //
      // Default: `7000`
      withWebhook(webhook): { applicationSet+: { containerPorts+: { webhook: webhook } } },
    },
    // ApplicationSet controller container-level security context (default: See [values.yaml])
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { applicationSet+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { applicationSet+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { applicationSet+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { applicationSet+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { applicationSet+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { applicationSet+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { applicationSet+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { applicationSet+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { applicationSet+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      withSeccompProfile(seccompProfile): { applicationSet+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { applicationSet+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    emptyDir: {
      // EmptyDir size limit for applicationSet controller (default: `""` (defaults not set if not specified i.e. no size limit))
      //
      // Default: `""`
      withSizeLimit(sizeLimit): { applicationSet+: { emptyDir+: { sizeLimit: sizeLimit } } },
    },
    httproute: {
      // Transforms each element using the function f.
      mapHostnames(f): { applicationSet+: { httproute+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { applicationSet+: { httproute+: { parentRefs: std.map(f, super.parentRefs) } } },
      // Transforms each element using the function f.
      mapRules(f): { applicationSet+: { httproute+: { rules: std.map(f, super.rules) } } },
      // Helpers to construct a single item of `rules`.
      //
      // HTTPRoute rules configuration (default: `[]` (See [values.yaml]))
      rules: {
        // Transforms each element using the function f.
        mapMatches(f): { matches: std.map(f, super.matches) },
        // Helpers to construct a single item of `matches`.
        matches: {
          path: {
            // Default: `"PathPrefix"`
            withType(type): { path+: { type: type } },
            // Default: `"/api/webhook"`
            withValue(value): { path+: { value: value } },
          },
          withPath(path): { path: path },
          // **Note:** This function merges passed data with existing values
          withPathMixin(path): { path+: path },
        },
        withMatches(matches): { matches: if std.isArray(v=matches) then matches else [matches] },
        // **Note:** This function appends passed data to existing values
        withMatchesMixin(matches): { matches+: if std.isArray(v=matches) then matches else [matches] },
      },
      // Additional HTTPRoute annotations
      withAnnotations(annotations): { applicationSet+: { httproute+: { annotations: annotations } } },
      // Additional HTTPRoute annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { applicationSet+: { httproute+: { annotations+: annotations } } },
      // Enable HTTPRoute resource for Argo CD Applicationset Webhook (Gateway API)
      //
      // Default: `false`
      withEnabled(enabled): { applicationSet+: { httproute+: { enabled: enabled } } },
      // List of hostnames for the HTTPRoute (default: `[]` (See [values.yaml]))
      withHostnames(hostnames): { applicationSet+: { httproute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // List of hostnames for the HTTPRoute (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { applicationSet+: { httproute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // Additional HTTPRoute labels
      withLabels(labels): { applicationSet+: { httproute+: { labels: labels } } },
      // Additional HTTPRoute labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { applicationSet+: { httproute+: { labels+: labels } } },
      // Gateway API parentRefs for the HTTPRoute Must reference an existing Gateway (default: `[]` (See [values.yaml]))
      withParentRefs(parentRefs): { applicationSet+: { httproute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // Gateway API parentRefs for the HTTPRoute Must reference an existing Gateway (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { applicationSet+: { httproute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // HTTPRoute rules configuration (default: `[]` (See [values.yaml]))
      withRules(rules): { applicationSet+: { httproute+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // HTTPRoute rules configuration (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { applicationSet+: { httproute+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    image: {
      // Image pull policy for the ApplicationSet controller (default: `""` (defaults to global.image.imagePullPolicy))
      //
      // Default: `""`
      withImagePullPolicy(imagePullPolicy): { applicationSet+: { image+: { imagePullPolicy: imagePullPolicy } } },
      // Repository to use for the ApplicationSet controller (default: `""` (defaults to global.image.repository))
      //
      // Default: `""`
      withRepository(repository): { applicationSet+: { image+: { repository: repository } } },
      // Tag to use for the ApplicationSet controller (default: `""` (defaults to global.image.tag))
      //
      // Default: `""`
      withTag(tag): { applicationSet+: { image+: { tag: tag } } },
    },
    ingress: {
      // Transforms each element using the function f.
      mapExtraHosts(f): { applicationSet+: { ingress+: { extraHosts: std.map(f, super.extraHosts) } } },
      // Transforms each element using the function f.
      mapExtraPaths(f): { applicationSet+: { ingress+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapExtraRules(f): { applicationSet+: { ingress+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapExtraTls(f): { applicationSet+: { ingress+: { extraTls: std.map(f, super.extraTls) } } },
      // Additional ingress annotations
      withAnnotations(annotations): { applicationSet+: { ingress+: { annotations: annotations } } },
      // Additional ingress annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { applicationSet+: { ingress+: { annotations+: annotations } } },
      // Enable an ingress resource for ApplicationSet webhook
      //
      // Default: `false`
      withEnabled(enabled): { applicationSet+: { ingress+: { enabled: enabled } } },
      // The list of additional hostnames to be covered by ingress record (default: `[]` (See [values.yaml]))
      withExtraHosts(extraHosts): { applicationSet+: { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // The list of additional hostnames to be covered by ingress record (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withExtraHostsMixin(extraHosts): { applicationSet+: { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // Additional ingress paths (default: `[]` (See [values.yaml]))
      withExtraPaths(extraPaths): { applicationSet+: { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Additional ingress paths (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { applicationSet+: { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Additional ingress rules (default: `[]` (See [values.yaml]))
      withExtraRules(extraRules): { applicationSet+: { ingress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Additional ingress rules (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { applicationSet+: { ingress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Additional ingress TLS configuration (default: `[]` (See [values.yaml]))
      withExtraTls(extraTls): { applicationSet+: { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // Additional ingress TLS configuration (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withExtraTlsMixin(extraTls): { applicationSet+: { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // Argo CD ApplicationSet hostname (default: `""` (defaults to global.domain))
      //
      // Default: `""`
      withHostname(hostname): { applicationSet+: { ingress+: { hostname: hostname } } },
      // Defines which ingress ApplicationSet controller will implement the resource
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { applicationSet+: { ingress+: { ingressClassName: ingressClassName } } },
      // Additional ingress labels
      withLabels(labels): { applicationSet+: { ingress+: { labels: labels } } },
      // Additional ingress labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { applicationSet+: { ingress+: { labels+: labels } } },
      // List of ingress paths
      //
      // Default: `"/api/webhook"`
      withPath(path): { applicationSet+: { ingress+: { path: path } } },
      // Ingress path type. One of `Exact`, `Prefix` or `ImplementationSpecific`
      //
      // Default: `"Prefix"`
      withPathType(pathType): { applicationSet+: { ingress+: { pathType: pathType } } },
      // Enable TLS configuration for the hostname defined at `applicationSet.webhook.ingress.hostname` TLS certificate will be retrieved from a TLS secret with name:`argocd-applicationset-controller-tls`
      //
      // Default: `false`
      withTls(tls): { applicationSet+: { ingress+: { tls: tls } } },
    },
    listenerset: {
      // allowedRoutes for the synthesized listener
      allowedRoutes: {
        namespaces: {
          // Default: `"Same"`
          withFrom(from): { applicationSet+: { listenerset+: { allowedRoutes+: { namespaces+: { from: from } } } } },
        },
        withNamespaces(namespaces): { applicationSet+: { listenerset+: { allowedRoutes+: { namespaces: namespaces } } } },
        // **Note:** This function merges passed data with existing values
        withNamespacesMixin(namespaces): { applicationSet+: { listenerset+: { allowedRoutes+: { namespaces+: namespaces } } } },
      },
      // Transforms each element using the function f.
      mapListeners(f): { applicationSet+: { listenerset+: { listeners: std.map(f, super.listeners) } } },
      // TLS configuration for the synthesized listener
      tls: {
        // Enable TLS on the synthesized listener
        //
        // Default: `true`
        withEnabled(enabled): { applicationSet+: { listenerset+: { tls+: { enabled: enabled } } } },
        // TLS termination mode
        //
        // Default: `"Terminate"`
        withMode(mode): { applicationSet+: { listenerset+: { tls+: { mode: mode } } } },
        // Secret name for TLS certificate. Defaults to `argocd-applicationset-controller-tls` when empty.
        //
        // Default: `""`
        withSecretName(secretName): { applicationSet+: { listenerset+: { tls+: { secretName: secretName } } } },
      },
      // allowedRoutes for the synthesized listener
      withAllowedRoutes(allowedRoutes): { applicationSet+: { listenerset+: { allowedRoutes: allowedRoutes } } },
      // allowedRoutes for the synthesized listener
      //
      // **Note:** This function merges passed data with existing values
      withAllowedRoutesMixin(allowedRoutes): { applicationSet+: { listenerset+: { allowedRoutes+: allowedRoutes } } },
      // Additional ListenerSet annotations
      withAnnotations(annotations): { applicationSet+: { listenerset+: { annotations: annotations } } },
      // Additional ListenerSet annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { applicationSet+: { listenerset+: { annotations+: annotations } } },
      // Enable ListenerSet resource for Argo CD ApplicationSet webhook (Gateway API)
      //
      // Default: `false`
      withEnabled(enabled): { applicationSet+: { listenerset+: { enabled: enabled } } },
      // Hostname for the synthesized listener. Defaults to global.domain when empty.
      //
      // Default: `""`
      withHostname(hostname): { applicationSet+: { listenerset+: { hostname: hostname } } },
      // Additional ListenerSet labels
      withLabels(labels): { applicationSet+: { listenerset+: { labels: labels } } },
      // Additional ListenerSet labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { applicationSet+: { listenerset+: { labels+: labels } } },
      // Name of the synthesized listener. Also used as sectionName in auto-derived httproute parentRefs. When `listeners` is set, sectionName is only kept if one of the listeners has this name.
      //
      // Default: `"https"`
      withListenerName(listenerName): { applicationSet+: { listenerset+: { listenerName: listenerName } } },
      // Listeners to attach to the parent Gateway. When non-empty, used verbatim and all synthesized listener fields above are ignored. (default: `[]` (See [values.yaml]))
      withListeners(listeners): { applicationSet+: { listenerset+: { listeners: if std.isArray(v=listeners) then listeners else [listeners] } } },
      // Listeners to attach to the parent Gateway. When non-empty, used verbatim and all synthesized listener fields above are ignored. (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withListenersMixin(listeners): { applicationSet+: { listenerset+: { listeners+: if std.isArray(v=listeners) then listeners else [listeners] } } },
      // Gateway API parentRef for the ListenerSet Must reference an existing Gateway. Unlike HTTPRoute, ListenerSet accepts exactly one parentRef. (default: `{}` (See [values.yaml]))
      withParentRef(parentRef): { applicationSet+: { listenerset+: { parentRef: parentRef } } },
      // Gateway API parentRef for the ListenerSet Must reference an existing Gateway. Unlike HTTPRoute, ListenerSet accepts exactly one parentRef. (default: `{}` (See [values.yaml]))
      //
      // **Note:** This function merges passed data with existing values
      withParentRefMixin(parentRef): { applicationSet+: { listenerset+: { parentRef+: parentRef } } },
      // Port for the synthesized listener
      //
      // Default: `443`
      withPort(port): { applicationSet+: { listenerset+: { port: port } } },
      // Protocol for the synthesized listener
      //
      // Default: `"HTTPS"`
      withProtocol(protocol): { applicationSet+: { listenerset+: { protocol: protocol } } },
      // TLS configuration for the synthesized listener
      withTls(tls): { applicationSet+: { listenerset+: { tls: tls } } },
      // TLS configuration for the synthesized listener
      //
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { applicationSet+: { listenerset+: { tls+: tls } } },
    },
    livenessProbe: {
      // Enable Kubernetes liveness probe for ApplicationSet controller
      //
      // Default: `false`
      withEnabled(enabled): { applicationSet+: { livenessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { applicationSet+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { applicationSet+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { applicationSet+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { applicationSet+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { applicationSet+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { applicationSet+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { applicationSet+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { applicationSet+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { applicationSet+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { applicationSet+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { applicationSet+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { applicationSet+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { applicationSet+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { applicationSet+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { applicationSet+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    metrics: {
      service: {
        // Metrics service annotations
        withAnnotations(annotations): { applicationSet+: { metrics+: { service+: { annotations: annotations } } } },
        // Metrics service annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { applicationSet+: { metrics+: { service+: { annotations+: annotations } } } },
        // Metrics service clusterIP. `None` makes a "headless service" (no virtual IP)
        //
        // Default: `""`
        withClusterIP(clusterIP): { applicationSet+: { metrics+: { service+: { clusterIP: clusterIP } } } },
        // Metrics service labels
        withLabels(labels): { applicationSet+: { metrics+: { service+: { labels: labels } } } },
        // Metrics service labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { applicationSet+: { metrics+: { service+: { labels+: labels } } } },
        // Metrics service port name
        //
        // Default: `"http-metrics"`
        withPortName(portName): { applicationSet+: { metrics+: { service+: { portName: portName } } } },
        // Metrics service port
        //
        // Default: `8080`
        withServicePort(servicePort): { applicationSet+: { metrics+: { service+: { servicePort: servicePort } } } },
        // Metrics service type
        //
        // Default: `"ClusterIP"`
        withType(type): { applicationSet+: { metrics+: { service+: { type: type } } } },
      },
      serviceMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { applicationSet+: { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { applicationSet+: { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        // Prometheus ServiceMonitor labels
        withAdditionalLabels(additionalLabels): { applicationSet+: { metrics+: { serviceMonitor+: { additionalLabels: additionalLabels } } } },
        // Prometheus ServiceMonitor labels
        //
        // **Note:** This function merges passed data with existing values
        withAdditionalLabelsMixin(additionalLabels): { applicationSet+: { metrics+: { serviceMonitor+: { additionalLabels+: additionalLabels } } } },
        // Prometheus ServiceMonitor annotations
        withAnnotations(annotations): { applicationSet+: { metrics+: { serviceMonitor+: { annotations: annotations } } } },
        // Prometheus ServiceMonitor annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { applicationSet+: { metrics+: { serviceMonitor+: { annotations+: annotations } } } },
        // Enable a prometheus ServiceMonitor
        //
        // Default: `false`
        withEnabled(enabled): { applicationSet+: { metrics+: { serviceMonitor+: { enabled: enabled } } } },
        // When true, honorLabels preserves the metric’s labels when they collide with the target’s labels.
        //
        // Default: `false`
        withHonorLabels(honorLabels): { applicationSet+: { metrics+: { serviceMonitor+: { honorLabels: honorLabels } } } },
        // Prometheus ServiceMonitor interval
        //
        // Default: `"30s"`
        withInterval(interval): { applicationSet+: { metrics+: { serviceMonitor+: { interval: interval } } } },
        // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
        withMetricRelabelings(metricRelabelings): { applicationSet+: { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
        //
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { applicationSet+: { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus ServiceMonitor namespace
        //
        // Default: `""`
        withNamespace(namespace): { applicationSet+: { metrics+: { serviceMonitor+: { namespace: namespace } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        withRelabelings(relabelings): { applicationSet+: { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        //
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { applicationSet+: { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus ServiceMonitor scheme
        //
        // Default: `""`
        withScheme(scheme): { applicationSet+: { metrics+: { serviceMonitor+: { scheme: scheme } } } },
        // Prometheus ServiceMonitor scrapeTimeout. If empty, Prometheus uses the global scrape timeout unless it is less than the target's scrape interval value in which the latter is used.
        //
        // Default: `""`
        withScrapeTimeout(scrapeTimeout): { applicationSet+: { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } } },
        // Prometheus ServiceMonitor selector
        withSelector(selector): { applicationSet+: { metrics+: { serviceMonitor+: { selector: selector } } } },
        // Prometheus ServiceMonitor selector
        //
        // **Note:** This function merges passed data with existing values
        withSelectorMixin(selector): { applicationSet+: { metrics+: { serviceMonitor+: { selector+: selector } } } },
        // Prometheus ServiceMonitor tlsConfig
        withTlsConfig(tlsConfig): { applicationSet+: { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } } },
        // Prometheus ServiceMonitor tlsConfig
        //
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { applicationSet+: { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } } },
      },
      // Deploy metrics service
      //
      // Default: `false`
      withEnabled(enabled): { applicationSet+: { metrics+: { enabled: enabled } } },
      withService(service): { applicationSet+: { metrics+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { applicationSet+: { metrics+: { service+: service } } },
      withServiceMonitor(serviceMonitor): { applicationSet+: { metrics+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { applicationSet+: { metrics+: { serviceMonitor+: serviceMonitor } } },
    },
    networkPolicy: {
      // Default network policy rules used by ApplicationSet controller (default: `false` (defaults to global.networkPolicy.create))
      //
      // Default: `false`
      withCreate(create): { applicationSet+: { networkPolicy+: { create: create } } },
    },
    pdb: {
      // Annotations to be added to ApplicationSet controller pdb
      withAnnotations(annotations): { applicationSet+: { pdb+: { annotations: annotations } } },
      // Annotations to be added to ApplicationSet controller pdb
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { applicationSet+: { pdb+: { annotations+: annotations } } },
      // Deploy a [PodDisruptionBudget] for the ApplicationSet controller
      //
      // Default: `false`
      withEnabled(enabled): { applicationSet+: { pdb+: { enabled: enabled } } },
      // Labels to be added to ApplicationSet controller pdb
      withLabels(labels): { applicationSet+: { pdb+: { labels: labels } } },
      // Labels to be added to ApplicationSet controller pdb
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { applicationSet+: { pdb+: { labels+: labels } } },
      // Number of pods that are unavailable after eviction as number or percentage (eg.: 50%). Has higher precedence over `applicationSet.pdb.minAvailable`
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { applicationSet+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Number of pods that are available after eviction as number or percentage (eg.: 50%) (default: `""` (defaults to 0 if not specified))
      //
      // Default: `""`
      withMinAvailable(minAvailable): { applicationSet+: { pdb+: { minAvailable: minAvailable } } },
      // Policy for evicting unhealthy (not ready) pods, either `IfHealthyBudget` or `AlwaysAllow` Defaults to `IfHealthyBudget` if not set
      //
      // Default: `""`
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { applicationSet+: { pdb+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    readinessProbe: {
      // Enable Kubernetes liveness probe for ApplicationSet controller
      //
      // Default: `false`
      withEnabled(enabled): { applicationSet+: { readinessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { applicationSet+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { applicationSet+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { applicationSet+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { applicationSet+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { applicationSet+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      // ApplicationSet service annotations
      withAnnotations(annotations): { applicationSet+: { service+: { annotations: annotations } } },
      // ApplicationSet service annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { applicationSet+: { service+: { annotations+: annotations } } },
      // ApplicationSet service labels
      withLabels(labels): { applicationSet+: { service+: { labels: labels } } },
      // ApplicationSet service labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { applicationSet+: { service+: { labels+: labels } } },
      // ApplicationSet service port
      //
      // Default: `7000`
      withPort(port): { applicationSet+: { service+: { port: port } } },
      // ApplicationSet service port name
      //
      // Default: `"http-webhook"`
      withPortName(portName): { applicationSet+: { service+: { portName: portName } } },
      // ApplicationSet service type
      //
      // Default: `"ClusterIP"`
      withType(type): { applicationSet+: { service+: { type: type } } },
    },
    serviceAccount: {
      // Annotations applied to created service account
      withAnnotations(annotations): { applicationSet+: { serviceAccount+: { annotations: annotations } } },
      // Annotations applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { applicationSet+: { serviceAccount+: { annotations+: annotations } } },
      // Automount API credentials for the Service Account
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { applicationSet+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Create ApplicationSet controller service account
      //
      // Default: `true`
      withCreate(create): { applicationSet+: { serviceAccount+: { create: create } } },
      // Labels applied to created service account
      withLabels(labels): { applicationSet+: { serviceAccount+: { labels: labels } } },
      // Labels applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { applicationSet+: { serviceAccount+: { labels+: labels } } },
      // ApplicationSet controller service account name
      //
      // Default: `"argocd-applicationset-controller"`
      withName(name): { applicationSet+: { serviceAccount+: { name: name } } },
    },
    startupProbe: {
      // Enable Kubernetes startup probe for ApplicationSet controller
      //
      // Default: `false`
      withEnabled(enabled): { applicationSet+: { startupProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `20`
      withFailureThreshold(failureThreshold): { applicationSet+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { applicationSet+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { applicationSet+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { applicationSet+: { startupProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { applicationSet+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    vpa: {
      // Transforms each element using the function f.
      mapRecommenders(f): { applicationSet+: { vpa+: { recommenders: std.map(f, super.recommenders) } } },
      // Annotations to be added to ApplicationSet controller vpa
      withAnnotations(annotations): { applicationSet+: { vpa+: { annotations: annotations } } },
      // Annotations to be added to ApplicationSet controller vpa
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { applicationSet+: { vpa+: { annotations+: annotations } } },
      // Controls how VPA computes the recommended resources for ApplicationSet controller container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      withContainerPolicy(containerPolicy): { applicationSet+: { vpa+: { containerPolicy: containerPolicy } } },
      // Controls how VPA computes the recommended resources for ApplicationSet controller container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      //
      // **Note:** This function merges passed data with existing values
      withContainerPolicyMixin(containerPolicy): { applicationSet+: { vpa+: { containerPolicy+: containerPolicy } } },
      // Deploy a [VerticalPodAutoscaler](https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically/) for the ApplicationSet controller
      //
      // Default: `false`
      withEnabled(enabled): { applicationSet+: { vpa+: { enabled: enabled } } },
      // Labels to be added to ApplicationSet controller vpa
      withLabels(labels): { applicationSet+: { vpa+: { labels: labels } } },
      // Labels to be added to ApplicationSet controller vpa
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { applicationSet+: { vpa+: { labels+: labels } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      withRecommenders(recommenders): { applicationSet+: { vpa+: { recommenders: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      //
      // **Note:** This function appends passed data to existing values
      withRecommendersMixin(recommenders): { applicationSet+: { vpa+: { recommenders+: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      withStartupBoost(startupBoost): { applicationSet+: { vpa+: { startupBoost: startupBoost } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      //
      // **Note:** This function merges passed data with existing values
      withStartupBoostMixin(startupBoost): { applicationSet+: { vpa+: { startupBoost+: startupBoost } } },
      // One of the VPA operation modes Ref: https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically Note: Recreate update mode requires more than one replica unless the min-replicas VPA controller flag is overridden
      //
      // Default: `"Initial"`
      withUpdateMode(updateMode): { applicationSet+: { vpa+: { updateMode: updateMode } } },
    },
    // Assign custom [affinity] rules (default: `{}` (defaults to global.affinity preset))
    withAffinity(affinity): { applicationSet+: { affinity: affinity } },
    // Assign custom [affinity] rules (default: `{}` (defaults to global.affinity preset))
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { applicationSet+: { affinity+: affinity } },
    // Enable ApplicationSet in any namespace feature
    //
    // Default: `false`
    withAllowAnyNamespace(allowAnyNamespace): { applicationSet+: { allowAnyNamespace: allowAnyNamespace } },
    // Automount API credentials for the Service Account into the pod.
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { applicationSet+: { automountServiceAccountToken: automountServiceAccountToken } },
    withCertificate(certificate): { applicationSet+: { certificate: certificate } },
    // **Note:** This function merges passed data with existing values
    withCertificateMixin(certificate): { applicationSet+: { certificate+: certificate } },
    withContainerPorts(containerPorts): { applicationSet+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { applicationSet+: { containerPorts+: containerPorts } },
    // ApplicationSet controller container-level security context (default: See [values.yaml])
    withContainerSecurityContext(containerSecurityContext): { applicationSet+: { containerSecurityContext: containerSecurityContext } },
    // ApplicationSet controller container-level security context (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { applicationSet+: { containerSecurityContext+: containerSecurityContext } },
    // Annotations to be added to ApplicationSet controller Deployment
    withDeploymentAnnotations(deploymentAnnotations): { applicationSet+: { deploymentAnnotations: deploymentAnnotations } },
    // Annotations to be added to ApplicationSet controller Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { applicationSet+: { deploymentAnnotations+: deploymentAnnotations } },
    // Labels for the ApplicationSet controller Deployment
    withDeploymentLabels(deploymentLabels): { applicationSet+: { deploymentLabels: deploymentLabels } },
    // Labels for the ApplicationSet controller Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentLabelsMixin(deploymentLabels): { applicationSet+: { deploymentLabels+: deploymentLabels } },
    // Deployment strategy to be added to the ApplicationSet controller Deployment
    withDeploymentStrategy(deploymentStrategy): { applicationSet+: { deploymentStrategy: deploymentStrategy } },
    // Deployment strategy to be added to the ApplicationSet controller Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentStrategyMixin(deploymentStrategy): { applicationSet+: { deploymentStrategy+: deploymentStrategy } },
    // [DNS configuration]
    withDnsConfig(dnsConfig): { applicationSet+: { dnsConfig: dnsConfig } },
    // [DNS configuration]
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { applicationSet+: { dnsConfig+: dnsConfig } },
    // Alternative DNS policy for ApplicationSet controller pods
    //
    // Default: `"ClusterFirst"`
    withDnsPolicy(dnsPolicy): { applicationSet+: { dnsPolicy: dnsPolicy } },
    withEmptyDir(emptyDir): { applicationSet+: { emptyDir: emptyDir } },
    // **Note:** This function merges passed data with existing values
    withEmptyDirMixin(emptyDir): { applicationSet+: { emptyDir+: emptyDir } },
    // Volume sources for `gpgKeyring`, `tmp`. Unset entries use the component emptyDir settings.
    withExistingVolumes(existingVolumes): { applicationSet+: { existingVolumes: existingVolumes } },
    // Volume sources for `gpgKeyring`, `tmp`. Unset entries use the component emptyDir settings.
    //
    // **Note:** This function merges passed data with existing values
    withExistingVolumesMixin(existingVolumes): { applicationSet+: { existingVolumes+: existingVolumes } },
    // ApplicationSet controller command line flags
    withExtraArgs(extraArgs): { applicationSet+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // ApplicationSet controller command line flags
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { applicationSet+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional containers to be added to the ApplicationSet controller pod Note: Supports use of custom Helm templates
    withExtraContainers(extraContainers): { applicationSet+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Additional containers to be added to the ApplicationSet controller pod Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { applicationSet+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Environment variables to pass to the ApplicationSet controller
    withExtraEnv(extraEnv): { applicationSet+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // envFrom to pass to the ApplicationSet controller (default: `[]` (See [values.yaml]))
    withExtraEnvFrom(extraEnvFrom): { applicationSet+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // envFrom to pass to the ApplicationSet controller (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { applicationSet+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // Environment variables to pass to the ApplicationSet controller
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { applicationSet+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // List of extra mounts to add (normally used with extraVolumes)
    withExtraVolumeMounts(extraVolumeMounts): { applicationSet+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // List of extra mounts to add (normally used with extraVolumes)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { applicationSet+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // List of extra volumes to add
    withExtraVolumes(extraVolumes): { applicationSet+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // List of extra volumes to add
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { applicationSet+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withHttproute(httproute): { applicationSet+: { httproute: httproute } },
    // **Note:** This function merges passed data with existing values
    withHttprouteMixin(httproute): { applicationSet+: { httproute+: httproute } },
    withImage(image): { applicationSet+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { applicationSet+: { image+: image } },
    // If defined, uses a Secret to pull an image from a private Docker registry or repository. (default: `[]` (defaults to global.imagePullSecrets))
    withImagePullSecrets(imagePullSecrets): { applicationSet+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // If defined, uses a Secret to pull an image from a private Docker registry or repository. (default: `[]` (defaults to global.imagePullSecrets))
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { applicationSet+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    withIngress(ingress): { applicationSet+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { applicationSet+: { ingress+: ingress } },
    // Init containers to add to the ApplicationSet controller pod Note: Supports use of custom Helm templates
    withInitContainers(initContainers): { applicationSet+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Init containers to add to the ApplicationSet controller pod Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { applicationSet+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    withListenerset(listenerset): { applicationSet+: { listenerset: listenerset } },
    // **Note:** This function merges passed data with existing values
    withListenersetMixin(listenerset): { applicationSet+: { listenerset+: listenerset } },
    withLivenessProbe(livenessProbe): { applicationSet+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { applicationSet+: { livenessProbe+: livenessProbe } },
    withMetrics(metrics): { applicationSet+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { applicationSet+: { metrics+: metrics } },
    // ApplicationSet controller name string
    //
    // Default: `"applicationset-controller"`
    withName(name): { applicationSet+: { name: name } },
    withNetworkPolicy(networkPolicy): { applicationSet+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { applicationSet+: { networkPolicy+: networkPolicy } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    withNodeSelector(nodeSelector): { applicationSet+: { nodeSelector: nodeSelector } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { applicationSet+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { applicationSet+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { applicationSet+: { pdb+: pdb } },
    // Annotations for the ApplicationSet controller pods
    withPodAnnotations(podAnnotations): { applicationSet+: { podAnnotations: podAnnotations } },
    // Annotations for the ApplicationSet controller pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { applicationSet+: { podAnnotations+: podAnnotations } },
    // Labels for the ApplicationSet controller pods
    withPodLabels(podLabels): { applicationSet+: { podLabels: podLabels } },
    // Labels for the ApplicationSet controller pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { applicationSet+: { podLabels+: podLabels } },
    // Priority class for the ApplicationSet controller pods (default: `""` (defaults to global.priorityClassName))
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { applicationSet+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { applicationSet+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { applicationSet+: { readinessProbe+: readinessProbe } },
    // The number of ApplicationSet controller pods to run
    //
    // Default: `1`
    withReplicas(replicas): { applicationSet+: { replicas: replicas } },
    // Resource limits and requests for the ApplicationSet controller pods.
    withResources(resources): { applicationSet+: { resources: resources } },
    // Resource limits and requests for the ApplicationSet controller pods.
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { applicationSet+: { resources+: resources } },
    // Runtime class name for the ApplicationSet controller (default: `""` (defaults to global.runtimeClassName))
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { applicationSet+: { runtimeClassName: runtimeClassName } },
    withService(service): { applicationSet+: { service: service } },
    withServiceAccount(serviceAccount): { applicationSet+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { applicationSet+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { applicationSet+: { service+: service } },
    withStartupProbe(startupProbe): { applicationSet+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { applicationSet+: { startupProbe+: startupProbe } },
    // terminationGracePeriodSeconds for container lifecycle hook
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { applicationSet+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    withTolerations(tolerations): { applicationSet+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { applicationSet+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Assign custom [TopologySpreadConstraints] rules to the ApplicationSet controller (default: `[]` (defaults to global.topologySpreadConstraints))
    withTopologySpreadConstraints(topologySpreadConstraints): { applicationSet+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Assign custom [TopologySpreadConstraints] rules to the ApplicationSet controller (default: `[]` (defaults to global.topologySpreadConstraints))
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { applicationSet+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withVpa(vpa): { applicationSet+: { vpa: vpa } },
    // **Note:** This function merges passed data with existing values
    withVpaMixin(vpa): { applicationSet+: { vpa+: vpa } },
  },
  commitServer: {
    // commit server container-level security context (default: See [values.yaml])
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { commitServer+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { commitServer+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { commitServer+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { commitServer+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { commitServer+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { commitServer+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { commitServer+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { commitServer+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { commitServer+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      withSeccompProfile(seccompProfile): { commitServer+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { commitServer+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    image: {
      // Image pull policy for the commit server (default: `""` (defaults to global.image.imagePullPolicy))
      //
      // Default: `""`
      withImagePullPolicy(imagePullPolicy): { commitServer+: { image+: { imagePullPolicy: imagePullPolicy } } },
      // Repository to use for the commit server (default: `""` (defaults to global.image.repository))
      //
      // Default: `""`
      withRepository(repository): { commitServer+: { image+: { repository: repository } } },
      // Tag to use for the commit server (default: `""` (defaults to global.image.tag))
      //
      // Default: `""`
      withTag(tag): { commitServer+: { image+: { tag: tag } } },
    },
    livenessProbe: {
      // Enable Kubernetes liveness probe for commit server
      //
      // Default: `true`
      withEnabled(enabled): { commitServer+: { livenessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { commitServer+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Http path to use for the liveness probe
      //
      // Default: `"/healthz?full=true"`
      withHttpPath(httpPath): { commitServer+: { livenessProbe+: { httpPath: httpPath } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { commitServer+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `30`
      withPeriodSeconds(periodSeconds): { commitServer+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { commitServer+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { commitServer+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { commitServer+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { commitServer+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { commitServer+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { commitServer+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapTolerations(f): { commitServer+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { commitServer+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    metrics: {
      service: {
        // Metrics service annotations
        withAnnotations(annotations): { commitServer+: { metrics+: { service+: { annotations: annotations } } } },
        // Metrics service annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { commitServer+: { metrics+: { service+: { annotations+: annotations } } } },
        // Metrics service clusterIP. `None` makes a "headless service" (no virtual IP)
        //
        // Default: `""`
        withClusterIP(clusterIP): { commitServer+: { metrics+: { service+: { clusterIP: clusterIP } } } },
        // Metrics service labels
        withLabels(labels): { commitServer+: { metrics+: { service+: { labels: labels } } } },
        // Metrics service labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { commitServer+: { metrics+: { service+: { labels+: labels } } } },
        // Metrics service port name
        //
        // Default: `"metrics"`
        withPortName(portName): { commitServer+: { metrics+: { service+: { portName: portName } } } },
        // Metrics service port
        //
        // Default: `8087`
        withServicePort(servicePort): { commitServer+: { metrics+: { service+: { servicePort: servicePort } } } },
        // Metrics service type
        //
        // Default: `"ClusterIP"`
        withType(type): { commitServer+: { metrics+: { service+: { type: type } } } },
      },
      // Enables prometheus metrics server
      //
      // Default: `false`
      withEnabled(enabled): { commitServer+: { metrics+: { enabled: enabled } } },
      withService(service): { commitServer+: { metrics+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { commitServer+: { metrics+: { service+: service } } },
    },
    networkPolicy: {
      // Default network policy rules used by commit server (default: `false` (defaults to global.networkPolicy.create))
      //
      // Default: `false`
      withCreate(create): { commitServer+: { networkPolicy+: { create: create } } },
    },
    readinessProbe: {
      // Enable Kubernetes liveness probe for commit server
      //
      // Default: `true`
      withEnabled(enabled): { commitServer+: { readinessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { commitServer+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Http path to use for the readiness probe
      //
      // Default: `"/healthz"`
      withHttpPath(httpPath): { commitServer+: { readinessProbe+: { httpPath: httpPath } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { commitServer+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { commitServer+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { commitServer+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      // commit server service annotations
      withAnnotations(annotations): { commitServer+: { service+: { annotations: annotations } } },
      // commit server service annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { commitServer+: { service+: { annotations+: annotations } } },
      // commit server service labels
      withLabels(labels): { commitServer+: { service+: { labels: labels } } },
      // commit server service labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { commitServer+: { service+: { labels+: labels } } },
      // commit server service port
      //
      // Default: `8086`
      withPort(port): { commitServer+: { service+: { port: port } } },
      // commit server service port name
      //
      // Default: `"server"`
      withPortName(portName): { commitServer+: { service+: { portName: portName } } },
    },
    serviceAccount: {
      // Annotations applied to created service account
      withAnnotations(annotations): { commitServer+: { serviceAccount+: { annotations: annotations } } },
      // Annotations applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { commitServer+: { serviceAccount+: { annotations+: annotations } } },
      // Automount API credentials for the Service Account
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { commitServer+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Create commit server service account
      //
      // Default: `true`
      withCreate(create): { commitServer+: { serviceAccount+: { create: create } } },
      // Labels applied to created service account
      withLabels(labels): { commitServer+: { serviceAccount+: { labels: labels } } },
      // Labels applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { commitServer+: { serviceAccount+: { labels+: labels } } },
      // commit server service account name
      //
      // Default: `"argocd-commit-server"`
      withName(name): { commitServer+: { serviceAccount+: { name: name } } },
    },
    startupProbe: {
      // Enable Kubernetes startup probe for commit server
      //
      // Default: `false`
      withEnabled(enabled): { commitServer+: { startupProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `20`
      withFailureThreshold(failureThreshold): { commitServer+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Http path to use for the startup probe
      //
      // Default: `"/healthz"`
      withHttpPath(httpPath): { commitServer+: { startupProbe+: { httpPath: httpPath } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { commitServer+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { commitServer+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { commitServer+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    vpa: {
      // Transforms each element using the function f.
      mapRecommenders(f): { commitServer+: { vpa+: { recommenders: std.map(f, super.recommenders) } } },
      // Annotations to be added to commit server vpa
      withAnnotations(annotations): { commitServer+: { vpa+: { annotations: annotations } } },
      // Annotations to be added to commit server vpa
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { commitServer+: { vpa+: { annotations+: annotations } } },
      // Controls how VPA computes the recommended resources for commit server container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      withContainerPolicy(containerPolicy): { commitServer+: { vpa+: { containerPolicy: containerPolicy } } },
      // Controls how VPA computes the recommended resources for commit server container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      //
      // **Note:** This function merges passed data with existing values
      withContainerPolicyMixin(containerPolicy): { commitServer+: { vpa+: { containerPolicy+: containerPolicy } } },
      // Deploy a [VerticalPodAutoscaler](https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically/) for the commit server
      //
      // Default: `false`
      withEnabled(enabled): { commitServer+: { vpa+: { enabled: enabled } } },
      // Labels to be added to commit server vpa
      withLabels(labels): { commitServer+: { vpa+: { labels: labels } } },
      // Labels to be added to commit server vpa
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { commitServer+: { vpa+: { labels+: labels } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      withRecommenders(recommenders): { commitServer+: { vpa+: { recommenders: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      //
      // **Note:** This function appends passed data to existing values
      withRecommendersMixin(recommenders): { commitServer+: { vpa+: { recommenders+: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      withStartupBoost(startupBoost): { commitServer+: { vpa+: { startupBoost: startupBoost } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      //
      // **Note:** This function merges passed data with existing values
      withStartupBoostMixin(startupBoost): { commitServer+: { vpa+: { startupBoost+: startupBoost } } },
      // One of the VPA operation modes Ref: https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically Note: Recreate update mode requires more than one replica unless the min-replicas VPA controller flag is overridden
      //
      // Default: `"Initial"`
      withUpdateMode(updateMode): { commitServer+: { vpa+: { updateMode: updateMode } } },
    },
    // Assign custom [affinity] rules (default: `{}` (defaults to global.affinity preset))
    withAffinity(affinity): { commitServer+: { affinity: affinity } },
    // Assign custom [affinity] rules (default: `{}` (defaults to global.affinity preset))
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { commitServer+: { affinity+: affinity } },
    // Automount API credentials for the Service Account into the pod.
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { commitServer+: { automountServiceAccountToken: automountServiceAccountToken } },
    // commit server container-level security context (default: See [values.yaml])
    withContainerSecurityContext(containerSecurityContext): { commitServer+: { containerSecurityContext: containerSecurityContext } },
    // commit server container-level security context (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { commitServer+: { containerSecurityContext+: containerSecurityContext } },
    // Annotations to be added to commit server Deployment
    withDeploymentAnnotations(deploymentAnnotations): { commitServer+: { deploymentAnnotations: deploymentAnnotations } },
    // Annotations to be added to commit server Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { commitServer+: { deploymentAnnotations+: deploymentAnnotations } },
    // Labels for the commit server Deployment
    withDeploymentLabels(deploymentLabels): { commitServer+: { deploymentLabels: deploymentLabels } },
    // Labels for the commit server Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentLabelsMixin(deploymentLabels): { commitServer+: { deploymentLabels+: deploymentLabels } },
    // Deployment strategy to be added to the commit server Deployment
    withDeploymentStrategy(deploymentStrategy): { commitServer+: { deploymentStrategy: deploymentStrategy } },
    // Deployment strategy to be added to the commit server Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentStrategyMixin(deploymentStrategy): { commitServer+: { deploymentStrategy+: deploymentStrategy } },
    // [DNS configuration]
    withDnsConfig(dnsConfig): { commitServer+: { dnsConfig: dnsConfig } },
    // [DNS configuration]
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { commitServer+: { dnsConfig+: dnsConfig } },
    // Alternative DNS policy for commit server pods
    //
    // Default: `"ClusterFirst"`
    withDnsPolicy(dnsPolicy): { commitServer+: { dnsPolicy: dnsPolicy } },
    // Enable commit server
    //
    // Default: `false`
    withEnabled(enabled): { commitServer+: { enabled: enabled } },
    // commit server command line flags
    withExtraArgs(extraArgs): { commitServer+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // commit server command line flags
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { commitServer+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Environment variables to pass to the commit server
    withExtraEnv(extraEnv): { commitServer+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // envFrom to pass to the commit server (default: `[]` (See [values.yaml]))
    withExtraEnvFrom(extraEnvFrom): { commitServer+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // envFrom to pass to the commit server (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { commitServer+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // Environment variables to pass to the commit server
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { commitServer+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // List of extra mounts to add (normally used with extraVolumes)
    withExtraVolumeMounts(extraVolumeMounts): { commitServer+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // List of extra mounts to add (normally used with extraVolumes)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { commitServer+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // List of extra volumes to add
    withExtraVolumes(extraVolumes): { commitServer+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // List of extra volumes to add
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { commitServer+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withImage(image): { commitServer+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { commitServer+: { image+: image } },
    withLivenessProbe(livenessProbe): { commitServer+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { commitServer+: { livenessProbe+: livenessProbe } },
    withMetrics(metrics): { commitServer+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { commitServer+: { metrics+: metrics } },
    // Commit server name
    //
    // Default: `"commit-server"`
    withName(name): { commitServer+: { name: name } },
    withNetworkPolicy(networkPolicy): { commitServer+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { commitServer+: { networkPolicy+: networkPolicy } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    withNodeSelector(nodeSelector): { commitServer+: { nodeSelector: nodeSelector } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { commitServer+: { nodeSelector+: nodeSelector } },
    // Annotations for the commit server pods
    withPodAnnotations(podAnnotations): { commitServer+: { podAnnotations: podAnnotations } },
    // Annotations for the commit server pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { commitServer+: { podAnnotations+: podAnnotations } },
    // Labels for the commit server pods
    withPodLabels(podLabels): { commitServer+: { podLabels: podLabels } },
    // Labels for the commit server pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { commitServer+: { podLabels+: podLabels } },
    // Priority class for the commit server pods (default: `""` (defaults to global.priorityClassName))
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { commitServer+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { commitServer+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { commitServer+: { readinessProbe+: readinessProbe } },
    // Resource limits and requests for the commit server pods.
    withResources(resources): { commitServer+: { resources: resources } },
    // Resource limits and requests for the commit server pods.
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { commitServer+: { resources+: resources } },
    // Runtime class name for the commit server (default: `""` (defaults to global.runtimeClassName))
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { commitServer+: { runtimeClassName: runtimeClassName } },
    withService(service): { commitServer+: { service: service } },
    withServiceAccount(serviceAccount): { commitServer+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { commitServer+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { commitServer+: { service+: service } },
    withStartupProbe(startupProbe): { commitServer+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { commitServer+: { startupProbe+: startupProbe } },
    // terminationGracePeriodSeconds for container lifecycle hook
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { commitServer+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    withTolerations(tolerations): { commitServer+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { commitServer+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Assign custom [TopologySpreadConstraints] rules to the commit server (default: `[]` (defaults to global.topologySpreadConstraints))
    withTopologySpreadConstraints(topologySpreadConstraints): { commitServer+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Assign custom [TopologySpreadConstraints] rules to the commit server (default: `[]` (defaults to global.topologySpreadConstraints))
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { commitServer+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    withVpa(vpa): { commitServer+: { vpa: vpa } },
    // **Note:** This function merges passed data with existing values
    withVpaMixin(vpa): { commitServer+: { vpa+: vpa } },
  },
  configs: {
    cm: {
      // Transforms each element using the function f.
      mapResourceExclusionsAdditional(f): { configs+: { cm+: { resourceExclusionsAdditional: std.map(f, super.resourceExclusionsAdditional) } } },
      // Enable local admin user Ref: https://argo-cd.readthedocs.io/en/latest/faq/#how-to-disable-admin-user
      //
      // Default: `true`
      withAdminEnabled(adminEnabled): { configs+: { cm+: { 'admin.enabled': adminEnabled } } },
      // Annotations to be added to argocd-cm configmap
      withAnnotations(annotations): { configs+: { cm+: { annotations: annotations } } },
      // Annotations to be added to argocd-cm configmap
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { configs+: { cm+: { annotations+: annotations } } },
      // The name of tracking label used by Argo CD for resource pruning
      //
      // Default: `"argocd.argoproj.io/instance"`
      withApplicationInstanceLabelKey(applicationInstanceLabelKey): { configs+: { cm+: { 'application.instanceLabelKey': applicationInstanceLabelKey } } },
      // Enable control of the service account used for the sync operation (alpha) Ref: https://argo-cd.readthedocs.io/en/stable/operator-manual/app-sync-using-impersonation/
      //
      // Default: `false`
      withApplicationSyncImpersonationEnabled(applicationSyncImpersonationEnabled): { configs+: { cm+: { 'application.sync.impersonation.enabled': applicationSyncImpersonationEnabled } } },
      // Create the argocd-cm configmap for [declarative setup]
      //
      // Default: `true`
      withCreate(create): { configs+: { cm+: { create: create } } },
      // Enable exec feature in Argo UI Ref: https://argo-cd.readthedocs.io/en/latest/operator-manual/rbac/#exec-resource
      //
      // Default: `false`
      withExecEnabled(execEnabled): { configs+: { cm+: { 'exec.enabled': execEnabled } } },
      // Ignoring status for all resources. An update will still be sent if the status update causes the health to change. (default: See [values.yaml])
      //
      // Default: `"jsonPointers:\n  - /status\n"`
      withResourceCustomizationsIgnoreResourceUpdatesAll(resourceCustomizationsIgnoreResourceUpdatesAll): { configs+: { cm+: { 'resource.customizations.ignoreResourceUpdates.all': resourceCustomizationsIgnoreResourceUpdatesAll } } },
      // Ignore the common scaling annotations (default: See [values.yaml])
      //
      // Default: `"jqPathExpressions:\n  - '.metadata.annotations.\"deployment.kubernetes.io/desired-replicas\"'\n  - '.metadata.annotatio...`
      withResourceCustomizationsIgnoreResourceUpdatesAppsReplicaSet(resourceCustomizationsIgnoreResourceUpdatesAppsReplicaSet): { configs+: { cm+: { 'resource.customizations.ignoreResourceUpdates.apps_ReplicaSet': resourceCustomizationsIgnoreResourceUpdatesAppsReplicaSet } } },
      // Some Application fields are generated and not related to the application updates itself The Application itself is already watched by the controller lister, but this configuration is applied for apps of apps (default: See [values.yaml])
      //
      // Default: `"jqPathExpressions:\n  - '.metadata.annotations.\"notified.notifications.argoproj.io\"'\n  - '.metadata.annotations.\"ar...`
      withResourceCustomizationsIgnoreResourceUpdatesArgoprojIoApplication(resourceCustomizationsIgnoreResourceUpdatesArgoprojIoApplication): { configs+: { cm+: { 'resource.customizations.ignoreResourceUpdates.argoproj.io_Application': resourceCustomizationsIgnoreResourceUpdatesArgoprojIoApplication } } },
      // Ignore Argo Rollouts generated fields (default: See [values.yaml])
      //
      // Default: `"jqPathExpressions:\n  - '.metadata.annotations.\"notified.notifications.argoproj.io\"'\n"`
      withResourceCustomizationsIgnoreResourceUpdatesArgoprojIoRollout(resourceCustomizationsIgnoreResourceUpdatesArgoprojIoRollout): { configs+: { cm+: { 'resource.customizations.ignoreResourceUpdates.argoproj.io_Rollout': resourceCustomizationsIgnoreResourceUpdatesArgoprojIoRollout } } },
      // Legacy annotations used on HPA autoscaling/v1 (default: See [values.yaml])
      //
      // Default: `"jqPathExpressions:\n  - '.metadata.annotations.\"autoscaling.alpha.kubernetes.io/behavior\"'\n  - '.metadata.annotation...`
      withResourceCustomizationsIgnoreResourceUpdatesAutoscalingHorizontalPodAutoscaler(resourceCustomizationsIgnoreResourceUpdatesAutoscalingHorizontalPodAutoscaler): { configs+: { cm+: { 'resource.customizations.ignoreResourceUpdates.autoscaling_HorizontalPodAutoscaler': resourceCustomizationsIgnoreResourceUpdatesAutoscalingHorizontalPodAutoscaler } } },
      // Ignore the cluster-autoscaler status (default: See [values.yaml])
      //
      // Default: `"jqPathExpressions:\n  # Ignore the cluster-autoscaler status\n  - '.metadata.annotations.\"cluster-autoscaler.kubernete...`
      withResourceCustomizationsIgnoreResourceUpdatesConfigMap(resourceCustomizationsIgnoreResourceUpdatesConfigMap): { configs+: { cm+: { 'resource.customizations.ignoreResourceUpdates.ConfigMap': resourceCustomizationsIgnoreResourceUpdatesConfigMap } } },
      // Ignores update if EndpointSlice is not excluded globally (default: See [values.yaml])
      //
      // Default: `"jsonPointers:\n  - /metadata\n  - /endpoints\n  - /ports\n"`
      withResourceCustomizationsIgnoreResourceUpdatesDiscoveryK8sIoEndpointSlice(resourceCustomizationsIgnoreResourceUpdatesDiscoveryK8sIoEndpointSlice): { configs+: { cm+: { 'resource.customizations.ignoreResourceUpdates.discovery.k8s.io_EndpointSlice': resourceCustomizationsIgnoreResourceUpdatesDiscoveryK8sIoEndpointSlice } } },
      // Ignores update if Endpoints is not excluded globally (default: See [values.yaml])
      //
      // Default: `"jsonPointers:\n  - /metadata\n  - /subsets\n"`
      withResourceCustomizationsIgnoreResourceUpdatesEndpoints(resourceCustomizationsIgnoreResourceUpdatesEndpoints): { configs+: { cm+: { 'resource.customizations.ignoreResourceUpdates.Endpoints': resourceCustomizationsIgnoreResourceUpdatesEndpoints } } },
      // Resource Exclusion/Inclusion (default: See [values.yaml])
      //
      // Default: `"### Network resources created by the Kubernetes control plane and excluded to reduce the number of watched events and U...`
      withResourceExclusions(resourceExclusions): { configs+: { cm+: { 'resource.exclusions': resourceExclusions } } },
      // Additional resource exclusions to append to the default `resource.exclusions` list above, so that the defaults can be kept up to date without needing to duplicate/override them. These entries are always appended, never substituted: if you also set `resource.exclusions` yourself, they are appended to your value rather than to the chart defaults. (default: `[]`)
      withResourceExclusionsAdditional(resourceExclusionsAdditional): { configs+: { cm+: { resourceExclusionsAdditional: if std.isArray(v=resourceExclusionsAdditional) then resourceExclusionsAdditional else [resourceExclusionsAdditional] } } },
      // Additional resource exclusions to append to the default `resource.exclusions` list above, so that the defaults can be kept up to date without needing to duplicate/override them. These entries are always appended, never substituted: if you also set `resource.exclusions` yourself, they are appended to your value rather than to the chart defaults. (default: `[]`)
      //
      // **Note:** This function appends passed data to existing values
      withResourceExclusionsAdditionalMixin(resourceExclusionsAdditional): { configs+: { cm+: { resourceExclusionsAdditional+: if std.isArray(v=resourceExclusionsAdditional) then resourceExclusionsAdditional else [resourceExclusionsAdditional] } } },
      // Enable Status Badge Ref: https://argo-cd.readthedocs.io/en/stable/user-guide/status-badge/
      //
      // Default: `false`
      withStatusbadgeEnabled(statusbadgeEnabled): { configs+: { cm+: { 'statusbadge.enabled': statusbadgeEnabled } } },
      // Timeout to refresh application data as well as target manifests cache
      //
      // Default: `"0s"`
      withTimeoutHardReconciliation(timeoutHardReconciliation): { configs+: { cm+: { 'timeout.hard.reconciliation': timeoutHardReconciliation } } },
      // Timeout to discover if a new manifests version got published to the repository
      //
      // Default: `"120s"`
      withTimeoutReconciliation(timeoutReconciliation): { configs+: { cm+: { 'timeout.reconciliation': timeoutReconciliation } } },
      // Maximum jitter added to the reconciliation timeout to spread out refreshes and reduce repo-server load
      //
      // Default: `"60s"`
      withTimeoutReconciliationJitter(timeoutReconciliationJitter): { configs+: { cm+: { 'timeout.reconciliation.jitter': timeoutReconciliationJitter } } },
    },
    cmp: {
      // Annotations to be added to argocd-cmp-cm configmap
      withAnnotations(annotations): { configs+: { cmp+: { annotations: annotations } } },
      // Annotations to be added to argocd-cmp-cm configmap
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { configs+: { cmp+: { annotations+: annotations } } },
      // Create the argocd-cmp-cm configmap
      //
      // Default: `false`
      withCreate(create): { configs+: { cmp+: { create: create } } },
      // Plugin yaml files to be added to argocd-cmp-cm
      withPlugins(plugins): { configs+: { cmp+: { plugins: plugins } } },
      // Plugin yaml files to be added to argocd-cmp-cm
      //
      // **Note:** This function merges passed data with existing values
      withPluginsMixin(plugins): { configs+: { cmp+: { plugins+: plugins } } },
    },
    gpg: {
      // Annotations to be added to argocd-gpg-keys-cm configmap
      withAnnotations(annotations): { configs+: { gpg+: { annotations: annotations } } },
      // Annotations to be added to argocd-gpg-keys-cm configmap
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { configs+: { gpg+: { annotations+: annotations } } },
      // [GnuPG] public keys to add to the keyring (default: `{}` (See [values.yaml]))
      withKeys(keys): { configs+: { gpg+: { keys: keys } } },
      // [GnuPG] public keys to add to the keyring (default: `{}` (See [values.yaml]))
      //
      // **Note:** This function merges passed data with existing values
      withKeysMixin(keys): { configs+: { gpg+: { keys+: keys } } },
    },
    params: {
      // Annotations to be added to the argocd-cmd-params-cm ConfigMap
      withAnnotations(annotations): { configs+: { params+: { annotations: annotations } } },
      // Annotations to be added to the argocd-cmd-params-cm ConfigMap
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { configs+: { params+: { annotations+: annotations } } },
      // Create the argocd-cmd-params-cm configmap If false, it is expected the configmap will be created by something else.
      //
      // Default: `true`
      withCreate(create): { configs+: { params+: { create: create } } },
    },
    rbac: {
      // Annotations to be added to argocd-rbac-cm configmap
      withAnnotations(annotations): { configs+: { rbac+: { annotations: annotations } } },
      // Annotations to be added to argocd-rbac-cm configmap
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { configs+: { rbac+: { annotations+: annotations } } },
      // Create the argocd-rbac-cm configmap with ([Argo CD RBAC policy]) definitions. If false, it is expected the configmap will be created by something else. Argo CD will not work if there is no configmap created with the name above.
      //
      // Default: `true`
      withCreate(create): { configs+: { rbac+: { create: create } } },
      // File containing user-defined policies and role definitions. (default: `''` (See [values.yaml]))
      //
      // Default: `""`
      withPolicyCsv(policyCsv): { configs+: { rbac+: { 'policy.csv': policyCsv } } },
      // The name of the default role which Argo CD will falls back to, when authorizing API requests (optional). If omitted or empty, users may be still be able to login, but will see no apps, projects, etc...
      //
      // Default: `""`
      withPolicyDefault(policyDefault): { configs+: { rbac+: { 'policy.default': policyDefault } } },
      // Matcher function for Casbin, `glob` for glob matcher and `regex` for regex matcher.
      //
      // Default: `"glob"`
      withPolicyMatchMode(policyMatchMode): { configs+: { rbac+: { 'policy.matchMode': policyMatchMode } } },
      // OIDC scopes to examine during rbac enforcement (in addition to `sub` scope). The scope value can be a string, or a list of strings.
      //
      // Default: `"[groups]"`
      withScopes(scopes): { configs+: { rbac+: { scopes: scopes } } },
    },
    secret: {
      azureDevops: {
        // Shared secret password for authenticating Azure DevOps webhook events
        //
        // Default: `""`
        withPassword(password): { configs+: { secret+: { azureDevops+: { password: password } } } },
        // Shared secret username for authenticating Azure DevOps webhook events
        //
        // Default: `""`
        withUsername(username): { configs+: { secret+: { azureDevops+: { username: username } } } },
      },
      // Annotations to be added to argocd-secret
      withAnnotations(annotations): { configs+: { secret+: { annotations: annotations } } },
      // Annotations to be added to argocd-secret
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { configs+: { secret+: { annotations+: annotations } } },
      // Bcrypt hashed admin password Argo expects the password in the secret to be bcrypt hashed. You can create this hash with `htpasswd -nbBC 10 "" $ARGO_PWD | tr -d ':\n' | sed 's/$2y/$2a/'`
      //
      // Default: `""`
      withArgocdServerAdminPassword(argocdServerAdminPassword): { configs+: { secret+: { argocdServerAdminPassword: argocdServerAdminPassword } } },
      // Admin password modification time. Eg. `"2006-01-02T15:04:05Z"` (default: `""` (defaults to current time))
      //
      // Default: `""`
      withArgocdServerAdminPasswordMtime(argocdServerAdminPasswordMtime): { configs+: { secret+: { argocdServerAdminPasswordMtime: argocdServerAdminPasswordMtime } } },
      withAzureDevops(azureDevops): { configs+: { secret+: { azureDevops: azureDevops } } },
      // **Note:** This function merges passed data with existing values
      withAzureDevopsMixin(azureDevops): { configs+: { secret+: { azureDevops+: azureDevops } } },
      // Shared secret for authenticating BitbucketServer webhook events
      //
      // Default: `""`
      withBitbucketServerSecret(bitbucketServerSecret): { configs+: { secret+: { bitbucketServerSecret: bitbucketServerSecret } } },
      // UUID for authenticating Bitbucket webhook events
      //
      // Default: `""`
      withBitbucketUUID(bitbucketUUID): { configs+: { secret+: { bitbucketUUID: bitbucketUUID } } },
      // Create the argocd-secret
      //
      // Default: `true`
      withCreateSecret(createSecret): { configs+: { secret+: { createSecret: createSecret } } },
      // add additional secrets to be added to argocd-secret Custom secrets. Useful for injecting SSO secrets into environment variables. Ref: https://argo-cd.readthedocs.io/en/stable/operator-manual/user-management/#sensitive-data-and-sso-client-secrets Note that all values must be non-empty.
      withExtra(extra): { configs+: { secret+: { extra: extra } } },
      // add additional secrets to be added to argocd-secret Custom secrets. Useful for injecting SSO secrets into environment variables. Ref: https://argo-cd.readthedocs.io/en/stable/operator-manual/user-management/#sensitive-data-and-sso-client-secrets Note that all values must be non-empty.
      //
      // **Note:** This function merges passed data with existing values
      withExtraMixin(extra): { configs+: { secret+: { extra+: extra } } },
      // Shared secret for authenticating GitHub webhook events
      //
      // Default: `""`
      withGithubSecret(githubSecret): { configs+: { secret+: { githubSecret: githubSecret } } },
      // Shared secret for authenticating GitLab webhook events
      //
      // Default: `""`
      withGitlabSecret(gitlabSecret): { configs+: { secret+: { gitlabSecret: gitlabSecret } } },
      // Shared secret for authenticating Gogs webhook events
      //
      // Default: `""`
      withGogsSecret(gogsSecret): { configs+: { secret+: { gogsSecret: gogsSecret } } },
      // Labels to be added to argocd-secret
      withLabels(labels): { configs+: { secret+: { labels: labels } } },
      // Labels to be added to argocd-secret
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { configs+: { secret+: { labels+: labels } } },
    },
    ssh: {
      // Annotations to be added to argocd-ssh-known-hosts-cm configmap
      withAnnotations(annotations): { configs+: { ssh+: { annotations: annotations } } },
      // Annotations to be added to argocd-ssh-known-hosts-cm configmap
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { configs+: { ssh+: { annotations+: annotations } } },
      // Specifies if the argocd-ssh-known-hosts-cm configmap should be created by Helm.
      //
      // Default: `true`
      withCreate(create): { configs+: { ssh+: { create: create } } },
      // Additional known hosts for private repositories
      //
      // Default: `""`
      withExtraHosts(extraHosts): { configs+: { ssh+: { extraHosts: extraHosts } } },
      // Known hosts to be added to the known host list by default. (default: See [values.yaml])
      //
      // Default: `"[altssh.bitbucket.org]:443 ecdsa-sha2-nistp256 AAAAE2VjZHNhLXNoYTItbmlzdHAyNTYAAAAIbmlzdHAyNTYAAABBBPIQmuzMBuKdWeF4+a2s...`
      withKnownHosts(knownHosts): { configs+: { ssh+: { knownHosts: knownHosts } } },
    },
    tls: {
      // Annotations to be added to argocd-tls-certs-cm configmap
      withAnnotations(annotations): { configs+: { tls+: { annotations: annotations } } },
      // Annotations to be added to argocd-tls-certs-cm configmap
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { configs+: { tls+: { annotations+: annotations } } },
      // TLS certificates for Git repositories (default: `{}` (See [values.yaml]))
      withCertificates(certificates): { configs+: { tls+: { certificates: certificates } } },
      // TLS certificates for Git repositories (default: `{}` (See [values.yaml]))
      //
      // **Note:** This function merges passed data with existing values
      withCertificatesMixin(certificates): { configs+: { tls+: { certificates+: certificates } } },
      // Specifies if the argocd-tls-certs-cm configmap should be created by Helm.
      //
      // Default: `true`
      withCreate(create): { configs+: { tls+: { create: create } } },
    },
    // Provide one or multiple [external cluster credentials] (default: `{}` (See [values.yaml]))
    withClusterCredentials(clusterCredentials): { configs+: { clusterCredentials: clusterCredentials } },
    // Provide one or multiple [external cluster credentials] (default: `{}` (See [values.yaml]))
    //
    // **Note:** This function merges passed data with existing values
    withClusterCredentialsMixin(clusterCredentials): { configs+: { clusterCredentials+: clusterCredentials } },
    withCm(cm): { configs+: { cm: cm } },
    // **Note:** This function merges passed data with existing values
    withCmMixin(cm): { configs+: { cm+: cm } },
    withCmp(cmp): { configs+: { cmp: cmp } },
    // **Note:** This function merges passed data with existing values
    withCmpMixin(cmp): { configs+: { cmp+: cmp } },
    // Repository credentials to be used as Templates for other repos Creates a secret for each key/value specified below to create repository credentials
    withCredentialTemplates(credentialTemplates): { configs+: { credentialTemplates: credentialTemplates } },
    // Annotations to be added to `configs.credentialTemplates` Secret
    withCredentialTemplatesAnnotations(credentialTemplatesAnnotations): { configs+: { credentialTemplatesAnnotations: credentialTemplatesAnnotations } },
    // Annotations to be added to `configs.credentialTemplates` Secret
    //
    // **Note:** This function merges passed data with existing values
    withCredentialTemplatesAnnotationsMixin(credentialTemplatesAnnotations): { configs+: { credentialTemplatesAnnotations+: credentialTemplatesAnnotations } },
    // Repository credentials to be used as Templates for other repos Creates a secret for each key/value specified below to create repository credentials
    //
    // **Note:** This function merges passed data with existing values
    withCredentialTemplatesMixin(credentialTemplates): { configs+: { credentialTemplates+: credentialTemplates } },
    withGpg(gpg): { configs+: { gpg: gpg } },
    // **Note:** This function merges passed data with existing values
    withGpgMixin(gpg): { configs+: { gpg+: gpg } },
    withParams(params): { configs+: { params: params } },
    // **Note:** This function merges passed data with existing values
    withParamsMixin(params): { configs+: { params+: params } },
    withRbac(rbac): { configs+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { configs+: { rbac+: rbac } },
    // Repositories list to be used by applications Creates a secret for each key/value specified below to create repositories Note: the last example in the list would use a repository credential template, configured under "configs.credentialTemplates".
    withRepositories(repositories): { configs+: { repositories: repositories } },
    // Annotations to be added to `configs.repositories` Secret
    withRepositoriesAnnotations(repositoriesAnnotations): { configs+: { repositoriesAnnotations: repositoriesAnnotations } },
    // Annotations to be added to `configs.repositories` Secret
    //
    // **Note:** This function merges passed data with existing values
    withRepositoriesAnnotationsMixin(repositoriesAnnotations): { configs+: { repositoriesAnnotations+: repositoriesAnnotations } },
    // Repositories list to be used by applications Creates a secret for each key/value specified below to create repositories Note: the last example in the list would use a repository credential template, configured under "configs.credentialTemplates".
    //
    // **Note:** This function merges passed data with existing values
    withRepositoriesMixin(repositories): { configs+: { repositories+: repositories } },
    withSecret(secret): { configs+: { secret: secret } },
    // **Note:** This function merges passed data with existing values
    withSecretMixin(secret): { configs+: { secret+: secret } },
    withSsh(ssh): { configs+: { ssh: ssh } },
    // **Note:** This function merges passed data with existing values
    withSshMixin(ssh): { configs+: { ssh+: ssh } },
    // Define custom [CSS styles] for your argo instance. This setting will automatically mount the provided CSS and reference it in the argo configuration. (default: `""` (See [values.yaml]))
    //
    // Default: `""`
    withStyles(styles): { configs+: { styles: styles } },
    withTls(tls): { configs+: { tls: tls } },
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { configs+: { tls+: tls } },
  },
  controller: {
    clusterRoleRules: {
      // Transforms each element using the function f.
      mapRules(f): { controller+: { clusterRoleRules+: { rules: std.map(f, super.rules) } } },
      // Enable custom rules for the application controller's ClusterRole resource
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { clusterRoleRules+: { enabled: enabled } } },
      // List of custom rules for the application controller's ClusterRole resource
      withRules(rules): { controller+: { clusterRoleRules+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // List of custom rules for the application controller's ClusterRole resource
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { controller+: { clusterRoleRules+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    containerPorts: {
      // Metrics container port
      //
      // Default: `8082`
      withMetrics(metrics): { controller+: { containerPorts+: { metrics: metrics } } },
    },
    // Application controller container-level security context (default: See [values.yaml])
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { controller+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { controller+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { controller+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { controller+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { controller+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { controller+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { controller+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { controller+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { controller+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      withSeccompProfile(seccompProfile): { controller+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { controller+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    emptyDir: {
      // EmptyDir size limit for application controller (default: `""` (defaults not set if not specified i.e. no size limit))
      //
      // Default: `""`
      withSizeLimit(sizeLimit): { controller+: { emptyDir+: { sizeLimit: sizeLimit } } },
    },
    image: {
      // Image pull policy for the application controller (default: `""` (defaults to global.image.imagePullPolicy))
      //
      // Default: `""`
      withImagePullPolicy(imagePullPolicy): { controller+: { image+: { imagePullPolicy: imagePullPolicy } } },
      // Repository to use for the application controller (default: `""` (defaults to global.image.repository))
      //
      // Default: `""`
      withRepository(repository): { controller+: { image+: { repository: repository } } },
      // Tag to use for the application controller (default: `""` (defaults to global.image.tag))
      //
      // Default: `""`
      withTag(tag): { controller+: { image+: { tag: tag } } },
    },
    livenessProbe: {
      // Enable Kubernetes liveness probe for Application controller
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { livenessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { controller+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Http path to use for the liveness probe
      //
      // Default: `"/healthz"`
      withHttpPath(httpPath): { controller+: { livenessProbe+: { httpPath: httpPath } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { controller+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `30`
      withPeriodSeconds(periodSeconds): { controller+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { controller+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { controller+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { controller+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapEnvFrom(f): { controller+: { envFrom: std.map(f, super.envFrom) } },
    // Transforms each element using the function f.
    mapExtraArgs(f): { controller+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { controller+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { controller+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { controller+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapRoleRules(f): { controller+: { roleRules: std.map(f, super.roleRules) } },
    // Transforms each element using the function f.
    mapTolerations(f): { controller+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { controller+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { controller+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { controller+: { volumes: std.map(f, super.volumes) } },
    metrics: {
      applicationLabels: {
        // Transforms each element using the function f.
        mapLabels(f): { controller+: { metrics+: { applicationLabels+: { labels: std.map(f, super.labels) } } } },
        // Enables additional labels in argocd_app_labels metric
        //
        // Default: `false`
        withEnabled(enabled): { controller+: { metrics+: { applicationLabels+: { enabled: enabled } } } },
        // Additional labels
        withLabels(labels): { controller+: { metrics+: { applicationLabels+: { labels: if std.isArray(v=labels) then labels else [labels] } } } },
        // Additional labels
        //
        // **Note:** This function appends passed data to existing values
        withLabelsMixin(labels): { controller+: { metrics+: { applicationLabels+: { labels+: if std.isArray(v=labels) then labels else [labels] } } } },
      },
      rules: {
        // Transforms each element using the function f.
        mapSpec(f): { controller+: { metrics+: { rules+: { spec: std.map(f, super.spec) } } } },
        // PrometheusRule labels
        withAdditionalLabels(additionalLabels): { controller+: { metrics+: { rules+: { additionalLabels: additionalLabels } } } },
        // PrometheusRule labels
        //
        // **Note:** This function merges passed data with existing values
        withAdditionalLabelsMixin(additionalLabels): { controller+: { metrics+: { rules+: { additionalLabels+: additionalLabels } } } },
        // PrometheusRule annotations
        withAnnotations(annotations): { controller+: { metrics+: { rules+: { annotations: annotations } } } },
        // PrometheusRule annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { controller+: { metrics+: { rules+: { annotations+: annotations } } } },
        // Deploy a PrometheusRule for the application controller
        //
        // Default: `false`
        withEnabled(enabled): { controller+: { metrics+: { rules+: { enabled: enabled } } } },
        // PrometheusRule namespace
        //
        // Default: `""`
        withNamespace(namespace): { controller+: { metrics+: { rules+: { namespace: namespace } } } },
        // PrometheusRule selector
        withSelector(selector): { controller+: { metrics+: { rules+: { selector: selector } } } },
        // PrometheusRule selector
        //
        // **Note:** This function merges passed data with existing values
        withSelectorMixin(selector): { controller+: { metrics+: { rules+: { selector+: selector } } } },
        // PrometheusRule.Spec for the application controller
        withSpec(spec): { controller+: { metrics+: { rules+: { spec: if std.isArray(v=spec) then spec else [spec] } } } },
        // PrometheusRule.Spec for the application controller
        //
        // **Note:** This function appends passed data to existing values
        withSpecMixin(spec): { controller+: { metrics+: { rules+: { spec+: if std.isArray(v=spec) then spec else [spec] } } } },
      },
      service: {
        // Metrics service annotations
        withAnnotations(annotations): { controller+: { metrics+: { service+: { annotations: annotations } } } },
        // Metrics service annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { controller+: { metrics+: { service+: { annotations+: annotations } } } },
        // Metrics service clusterIP. `None` makes a "headless service" (no virtual IP)
        //
        // Default: `""`
        withClusterIP(clusterIP): { controller+: { metrics+: { service+: { clusterIP: clusterIP } } } },
        // Metrics service labels
        withLabels(labels): { controller+: { metrics+: { service+: { labels: labels } } } },
        // Metrics service labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { controller+: { metrics+: { service+: { labels+: labels } } } },
        // Metrics service port name
        //
        // Default: `"http-metrics"`
        withPortName(portName): { controller+: { metrics+: { service+: { portName: portName } } } },
        // Metrics service port
        //
        // Default: `8082`
        withServicePort(servicePort): { controller+: { metrics+: { service+: { servicePort: servicePort } } } },
        // Metrics service type
        //
        // Default: `"ClusterIP"`
        withType(type): { controller+: { metrics+: { service+: { type: type } } } },
      },
      serviceMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { controller+: { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { controller+: { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        // Prometheus ServiceMonitor labels
        withAdditionalLabels(additionalLabels): { controller+: { metrics+: { serviceMonitor+: { additionalLabels: additionalLabels } } } },
        // Prometheus ServiceMonitor labels
        //
        // **Note:** This function merges passed data with existing values
        withAdditionalLabelsMixin(additionalLabels): { controller+: { metrics+: { serviceMonitor+: { additionalLabels+: additionalLabels } } } },
        // Prometheus ServiceMonitor annotations
        withAnnotations(annotations): { controller+: { metrics+: { serviceMonitor+: { annotations: annotations } } } },
        // Prometheus ServiceMonitor annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { controller+: { metrics+: { serviceMonitor+: { annotations+: annotations } } } },
        // Enable a prometheus ServiceMonitor
        //
        // Default: `false`
        withEnabled(enabled): { controller+: { metrics+: { serviceMonitor+: { enabled: enabled } } } },
        // When true, honorLabels preserves the metric’s labels when they collide with the target’s labels.
        //
        // Default: `false`
        withHonorLabels(honorLabels): { controller+: { metrics+: { serviceMonitor+: { honorLabels: honorLabels } } } },
        // Prometheus ServiceMonitor interval
        //
        // Default: `"30s"`
        withInterval(interval): { controller+: { metrics+: { serviceMonitor+: { interval: interval } } } },
        // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
        withMetricRelabelings(metricRelabelings): { controller+: { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
        //
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { controller+: { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus ServiceMonitor namespace
        //
        // Default: `""`
        withNamespace(namespace): { controller+: { metrics+: { serviceMonitor+: { namespace: namespace } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        withRelabelings(relabelings): { controller+: { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        //
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { controller+: { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus ServiceMonitor scheme
        //
        // Default: `""`
        withScheme(scheme): { controller+: { metrics+: { serviceMonitor+: { scheme: scheme } } } },
        // Prometheus ServiceMonitor scrapeTimeout. If empty, Prometheus uses the global scrape timeout unless it is less than the target's scrape interval value in which the latter is used.
        //
        // Default: `""`
        withScrapeTimeout(scrapeTimeout): { controller+: { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } } },
        // Prometheus ServiceMonitor selector
        withSelector(selector): { controller+: { metrics+: { serviceMonitor+: { selector: selector } } } },
        // Prometheus ServiceMonitor selector
        //
        // **Note:** This function merges passed data with existing values
        withSelectorMixin(selector): { controller+: { metrics+: { serviceMonitor+: { selector+: selector } } } },
        // Prometheus ServiceMonitor tlsConfig
        withTlsConfig(tlsConfig): { controller+: { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } } },
        // Prometheus ServiceMonitor tlsConfig
        //
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { controller+: { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } } },
      },
      withApplicationLabels(applicationLabels): { controller+: { metrics+: { applicationLabels: applicationLabels } } },
      // **Note:** This function merges passed data with existing values
      withApplicationLabelsMixin(applicationLabels): { controller+: { metrics+: { applicationLabels+: applicationLabels } } },
      // Deploy metrics service
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { metrics+: { enabled: enabled } } },
      withRules(rules): { controller+: { metrics+: { rules: rules } } },
      // **Note:** This function merges passed data with existing values
      withRulesMixin(rules): { controller+: { metrics+: { rules+: rules } } },
      withService(service): { controller+: { metrics+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { controller+: { metrics+: { service+: service } } },
      withServiceMonitor(serviceMonitor): { controller+: { metrics+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { controller+: { metrics+: { serviceMonitor+: serviceMonitor } } },
    },
    networkPolicy: {
      // Default network policy rules used by application controller (default: `false` (defaults to global.networkPolicy.create))
      //
      // Default: `false`
      withCreate(create): { controller+: { networkPolicy+: { create: create } } },
    },
    pdb: {
      // Annotations to be added to application controller pdb
      withAnnotations(annotations): { controller+: { pdb+: { annotations: annotations } } },
      // Annotations to be added to application controller pdb
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { controller+: { pdb+: { annotations+: annotations } } },
      // Deploy a [PodDisruptionBudget] for the application controller
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { pdb+: { enabled: enabled } } },
      // Labels to be added to application controller pdb
      withLabels(labels): { controller+: { pdb+: { labels: labels } } },
      // Labels to be added to application controller pdb
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { controller+: { pdb+: { labels+: labels } } },
      // Number of pods that are unavailable after eviction as number or percentage (eg.: 50%). Has higher precedence over `controller.pdb.minAvailable`
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { controller+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Number of pods that are available after eviction as number or percentage (eg.: 50%) (default: `""` (defaults to 0 if not specified))
      //
      // Default: `""`
      withMinAvailable(minAvailable): { controller+: { pdb+: { minAvailable: minAvailable } } },
      // Policy for evicting unhealthy (not ready) pods, either `IfHealthyBudget` or `AlwaysAllow` Defaults to `IfHealthyBudget` if not set
      //
      // Default: `""`
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { controller+: { pdb+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    readinessProbe: {
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { controller+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Http path to use for the readiness probe
      //
      // Default: `"/healthz"`
      withHttpPath(httpPath): { controller+: { readinessProbe+: { httpPath: httpPath } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { controller+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { controller+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { controller+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { controller+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      // Application controller service annotations
      withAnnotations(annotations): { controller+: { service+: { annotations: annotations } } },
      // Application controller service annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { controller+: { service+: { annotations+: annotations } } },
      // Application controller service labels
      withLabels(labels): { controller+: { service+: { labels: labels } } },
      // Application controller service labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { controller+: { service+: { labels+: labels } } },
    },
    serviceAccount: {
      // Annotations applied to created service account
      withAnnotations(annotations): { controller+: { serviceAccount+: { annotations: annotations } } },
      // Annotations applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { controller+: { serviceAccount+: { annotations+: annotations } } },
      // Automount API credentials for the Service Account
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { controller+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Create a service account for the application controller
      //
      // Default: `true`
      withCreate(create): { controller+: { serviceAccount+: { create: create } } },
      // Labels applied to created service account
      withLabels(labels): { controller+: { serviceAccount+: { labels: labels } } },
      // Labels applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { controller+: { serviceAccount+: { labels+: labels } } },
      // Service account name
      //
      // Default: `"argocd-application-controller"`
      withName(name): { controller+: { serviceAccount+: { name: name } } },
    },
    startupProbe: {
      // Enable Kubernetes startup probe for application controller
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { startupProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `20`
      withFailureThreshold(failureThreshold): { controller+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Http path to use for the startup probe
      //
      // Default: `"/healthz"`
      withHttpPath(httpPath): { controller+: { startupProbe+: { httpPath: httpPath } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { controller+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { controller+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { controller+: { startupProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { controller+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    vpa: {
      // Transforms each element using the function f.
      mapRecommenders(f): { controller+: { vpa+: { recommenders: std.map(f, super.recommenders) } } },
      // Annotations to be added to application controller vpa
      withAnnotations(annotations): { controller+: { vpa+: { annotations: annotations } } },
      // Annotations to be added to application controller vpa
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { controller+: { vpa+: { annotations+: annotations } } },
      // Controls how VPA computes the recommended resources for application controller container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      withContainerPolicy(containerPolicy): { controller+: { vpa+: { containerPolicy: containerPolicy } } },
      // Controls how VPA computes the recommended resources for application controller container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      //
      // **Note:** This function merges passed data with existing values
      withContainerPolicyMixin(containerPolicy): { controller+: { vpa+: { containerPolicy+: containerPolicy } } },
      // Deploy a [VerticalPodAutoscaler](https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically/) for the application controller
      //
      // Default: `false`
      withEnabled(enabled): { controller+: { vpa+: { enabled: enabled } } },
      // Labels to be added to application controller vpa
      withLabels(labels): { controller+: { vpa+: { labels: labels } } },
      // Labels to be added to application controller vpa
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { controller+: { vpa+: { labels+: labels } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      withRecommenders(recommenders): { controller+: { vpa+: { recommenders: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      //
      // **Note:** This function appends passed data to existing values
      withRecommendersMixin(recommenders): { controller+: { vpa+: { recommenders+: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      withStartupBoost(startupBoost): { controller+: { vpa+: { startupBoost: startupBoost } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      //
      // **Note:** This function merges passed data with existing values
      withStartupBoostMixin(startupBoost): { controller+: { vpa+: { startupBoost+: startupBoost } } },
      // One of the VPA operation modes Ref: https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically Note: Recreate update mode requires more than one replica unless the min-replicas VPA controller flag is overridden
      //
      // Default: `"Initial"`
      withUpdateMode(updateMode): { controller+: { vpa+: { updateMode: updateMode } } },
    },
    // Assign custom [affinity] rules to the deployment (default: `{}` (defaults to global.affinity preset))
    withAffinity(affinity): { controller+: { affinity: affinity } },
    // Assign custom [affinity] rules to the deployment (default: `{}` (defaults to global.affinity preset))
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { controller+: { affinity+: affinity } },
    // Automount API credentials for the Service Account into the pod.
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { controller+: { automountServiceAccountToken: automountServiceAccountToken } },
    withClusterRoleRules(clusterRoleRules): { controller+: { clusterRoleRules: clusterRoleRules } },
    // **Note:** This function merges passed data with existing values
    withClusterRoleRulesMixin(clusterRoleRules): { controller+: { clusterRoleRules+: clusterRoleRules } },
    withContainerPorts(containerPorts): { controller+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { controller+: { containerPorts+: containerPorts } },
    // Application controller container-level security context (default: See [values.yaml])
    withContainerSecurityContext(containerSecurityContext): { controller+: { containerSecurityContext: containerSecurityContext } },
    // Application controller container-level security context (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { controller+: { containerSecurityContext+: containerSecurityContext } },
    // Annotations for the application controller Deployment
    withDeploymentAnnotations(deploymentAnnotations): { controller+: { deploymentAnnotations: deploymentAnnotations } },
    // Annotations for the application controller Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { controller+: { deploymentAnnotations+: deploymentAnnotations } },
    // Labels for the application controller Deployment
    withDeploymentLabels(deploymentLabels): { controller+: { deploymentLabels: deploymentLabels } },
    // Labels for the application controller Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentLabelsMixin(deploymentLabels): { controller+: { deploymentLabels+: deploymentLabels } },
    // [DNS configuration]
    withDnsConfig(dnsConfig): { controller+: { dnsConfig: dnsConfig } },
    // [DNS configuration]
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { controller+: { dnsConfig+: dnsConfig } },
    // Alternative DNS policy for application controller pods
    //
    // Default: `"ClusterFirst"`
    withDnsPolicy(dnsPolicy): { controller+: { dnsPolicy: dnsPolicy } },
    // Enable dynamic cluster distribution (alpha) Ref: https://argo-cd.readthedocs.io/en/stable/operator-manual/dynamic-cluster-distribution This is done using a deployment instead of a statefulSet When replicas are added or removed, the sharding algorithm is re-run to ensure that the clusters are distributed according to the algorithm. If the algorithm is well-balanced, like round-robin, then the shards will be well-balanced.
    //
    // Default: `false`
    withDynamicClusterDistribution(dynamicClusterDistribution): { controller+: { dynamicClusterDistribution: dynamicClusterDistribution } },
    withEmptyDir(emptyDir): { controller+: { emptyDir: emptyDir } },
    // **Note:** This function merges passed data with existing values
    withEmptyDirMixin(emptyDir): { controller+: { emptyDir+: emptyDir } },
    // Environment variables to pass to application controller
    withEnv(env): { controller+: { env: if std.isArray(v=env) then env else [env] } },
    // envFrom to pass to application controller (default: `[]` (See [values.yaml]))
    withEnvFrom(envFrom): { controller+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // envFrom to pass to application controller (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withEnvFromMixin(envFrom): { controller+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Environment variables to pass to application controller
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { controller+: { env+: if std.isArray(v=env) then env else [env] } },
    // Volume sources for `home`, `tmp`. Unset entries use the component emptyDir settings.
    withExistingVolumes(existingVolumes): { controller+: { existingVolumes: existingVolumes } },
    // Volume sources for `home`, `tmp`. Unset entries use the component emptyDir settings.
    //
    // **Note:** This function merges passed data with existing values
    withExistingVolumesMixin(existingVolumes): { controller+: { existingVolumes+: existingVolumes } },
    // Additional command line arguments to pass to application controller
    withExtraArgs(extraArgs): { controller+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional command line arguments to pass to application controller
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { controller+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional containers to be added to the application controller pod Note: Supports use of custom Helm templates
    withExtraContainers(extraContainers): { controller+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Additional containers to be added to the application controller pod Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { controller+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Application controller heartbeat time Ref: https://argo-cd.readthedocs.io/en/stable/operator-manual/dynamic-cluster-distribution/#working-of-dynamic-distribution
    //
    // Default: `10`
    withHeartbeatTime(heartbeatTime): { controller+: { heartbeatTime: heartbeatTime } },
    // Host Network for application controller pods
    //
    // Default: `false`
    withHostNetwork(hostNetwork): { controller+: { hostNetwork: hostNetwork } },
    withImage(image): { controller+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { controller+: { image+: image } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    withImagePullSecrets(imagePullSecrets): { controller+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { controller+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Init containers to add to the application controller pod If your target Kubernetes cluster(s) require a custom credential (exec) plugin you could use this (and the same in the server pod) to provide such executable Ref: https://kubernetes.io/docs/reference/access-authn-authz/authentication/#client-go-credential-plugins Note: Supports use of custom Helm templates
    withInitContainers(initContainers): { controller+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Init containers to add to the application controller pod If your target Kubernetes cluster(s) require a custom credential (exec) plugin you could use this (and the same in the server pod) to provide such executable Ref: https://kubernetes.io/docs/reference/access-authn-authz/authentication/#client-go-credential-plugins Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { controller+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    withLivenessProbe(livenessProbe): { controller+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { controller+: { livenessProbe+: livenessProbe } },
    withMetrics(metrics): { controller+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { controller+: { metrics+: metrics } },
    // Application controller name string
    //
    // Default: `"application-controller"`
    withName(name): { controller+: { name: name } },
    withNetworkPolicy(networkPolicy): { controller+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { controller+: { networkPolicy+: networkPolicy } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    withNodeSelector(nodeSelector): { controller+: { nodeSelector: nodeSelector } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { controller+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { controller+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { controller+: { pdb+: pdb } },
    // Annotations to be added to application controller pods
    withPodAnnotations(podAnnotations): { controller+: { podAnnotations: podAnnotations } },
    // Annotations to be added to application controller pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { controller+: { podAnnotations+: podAnnotations } },
    // Labels to be added to application controller pods
    withPodLabels(podLabels): { controller+: { podLabels: podLabels } },
    // Labels to be added to application controller pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { controller+: { podLabels+: podLabels } },
    // Priority class for the application controller pods (default: `""` (defaults to global.priorityClassName))
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { controller+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { controller+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { controller+: { readinessProbe+: readinessProbe } },
    // The number of application controller pods to run. Additional replicas will cause sharding of managed clusters across number of replicas. With dynamic cluster distribution turned on, sharding of the clusters will gracefully rebalance if the number of replica's changes or one becomes unhealthy. (alpha)
    //
    // Default: `1`
    withReplicas(replicas): { controller+: { replicas: replicas } },
    // Resource limits and requests for the application controller pods
    withResources(resources): { controller+: { resources: resources } },
    // Resource limits and requests for the application controller pods
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { controller+: { resources+: resources } },
    // Maximum number of controller revisions that will be maintained in StatefulSet history
    //
    // Default: `5`
    withRevisionHistoryLimit(revisionHistoryLimit): { controller+: { revisionHistoryLimit: revisionHistoryLimit } },
    // List of custom rules for the application controller's Role resource
    withRoleRules(roleRules): { controller+: { roleRules: if std.isArray(v=roleRules) then roleRules else [roleRules] } },
    // List of custom rules for the application controller's Role resource
    //
    // **Note:** This function appends passed data to existing values
    withRoleRulesMixin(roleRules): { controller+: { roleRules+: if std.isArray(v=roleRules) then roleRules else [roleRules] } },
    // Runtime class name for the application controller (default: `""` (defaults to global.runtimeClassName))
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { controller+: { runtimeClassName: runtimeClassName } },
    withService(service): { controller+: { service: service } },
    withServiceAccount(serviceAccount): { controller+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { controller+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { controller+: { service+: service } },
    withStartupProbe(startupProbe): { controller+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { controller+: { startupProbe+: startupProbe } },
    // Annotations for the application controller StatefulSet
    withStatefulsetAnnotations(statefulsetAnnotations): { controller+: { statefulsetAnnotations: statefulsetAnnotations } },
    // Annotations for the application controller StatefulSet
    //
    // **Note:** This function merges passed data with existing values
    withStatefulsetAnnotationsMixin(statefulsetAnnotations): { controller+: { statefulsetAnnotations+: statefulsetAnnotations } },
    // Labels for the application controller StatefulSet
    withStatefulsetLabels(statefulsetLabels): { controller+: { statefulsetLabels: statefulsetLabels } },
    // Labels for the application controller StatefulSet
    //
    // **Note:** This function merges passed data with existing values
    withStatefulsetLabelsMixin(statefulsetLabels): { controller+: { statefulsetLabels+: statefulsetLabels } },
    // terminationGracePeriodSeconds for container lifecycle hook
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { controller+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    withTolerations(tolerations): { controller+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { controller+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Assign custom [TopologySpreadConstraints] rules to the application controller (default: `[]` (defaults to global.topologySpreadConstraints))
    withTopologySpreadConstraints(topologySpreadConstraints): { controller+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Assign custom [TopologySpreadConstraints] rules to the application controller (default: `[]` (defaults to global.topologySpreadConstraints))
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { controller+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Additional volumeMounts to the application controller main container
    withVolumeMounts(volumeMounts): { controller+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumeMounts to the application controller main container
    //
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { controller+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumes to the application controller pod
    withVolumes(volumes): { controller+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Additional volumes to the application controller pod
    //
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { controller+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
    withVpa(vpa): { controller+: { vpa: vpa } },
    // **Note:** This function merges passed data with existing values
    withVpaMixin(vpa): { controller+: { vpa+: vpa } },
  },
  crds: {
    // Annotations to be added to all CRDs
    annotations: {
      // Default: `"ServerSideApply=true"`
      withArgocdArgoprojIoSyncOptions(argocdArgoprojIoSyncOptions): { crds+: { annotations+: { 'argocd.argoproj.io/sync-options': argocdArgoprojIoSyncOptions } } },
    },
    // Additional labels to be added to all CRDs
    withAdditionalLabels(additionalLabels): { crds+: { additionalLabels: additionalLabels } },
    // Additional labels to be added to all CRDs
    //
    // **Note:** This function merges passed data with existing values
    withAdditionalLabelsMixin(additionalLabels): { crds+: { additionalLabels+: additionalLabels } },
    // Annotations to be added to all CRDs
    withAnnotations(annotations): { crds+: { annotations: annotations } },
    // Annotations to be added to all CRDs
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { crds+: { annotations+: annotations } },
    // Install and upgrade CRDs
    //
    // Default: `true`
    withInstall(install): { crds+: { install: install } },
    // Keep CRDs on chart uninstall
    //
    // Default: `true`
    withKeep(keep): { crds+: { keep: keep } },
  },
  dex: {
    certificateSecret: {
      // Annotations to be added to argocd-dex-server-tls secret
      withAnnotations(annotations): { dex+: { certificateSecret+: { annotations: annotations } } },
      // Annotations to be added to argocd-dex-server-tls secret
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { dex+: { certificateSecret+: { annotations+: annotations } } },
      // Certificate authority. Required for self-signed certificates.
      //
      // Default: `""`
      withCa(ca): { dex+: { certificateSecret+: { ca: ca } } },
      // Certificate data. Must contain SANs of Dex service (ie: argocd-dex-server, argocd-dex-server.argo-cd.svc)
      //
      // Default: `""`
      withCrt(crt): { dex+: { certificateSecret+: { crt: crt } } },
      // Create argocd-dex-server-tls secret
      //
      // Default: `false`
      withEnabled(enabled): { dex+: { certificateSecret+: { enabled: enabled } } },
      // Certificate private key
      //
      // Default: `""`
      withKey(key): { dex+: { certificateSecret+: { key: key } } },
      // Labels to be added to argocd-dex-server-tls secret
      withLabels(labels): { dex+: { certificateSecret+: { labels: labels } } },
      // Labels to be added to argocd-dex-server-tls secret
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { dex+: { certificateSecret+: { labels+: labels } } },
    },
    containerPorts: {
      // gRPC container port
      //
      // Default: `5557`
      withGrpc(grpc): { dex+: { containerPorts+: { grpc: grpc } } },
      // HTTP container port
      //
      // Default: `5556`
      withHttp(http): { dex+: { containerPorts+: { http: http } } },
      // Metrics container port
      //
      // Default: `5558`
      withMetrics(metrics): { dex+: { containerPorts+: { metrics: metrics } } },
    },
    // Dex container-level security context (default: See [values.yaml])
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { dex+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { dex+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { dex+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { dex+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { dex+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { dex+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { dex+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { dex+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { dex+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `1001`
      withRunAsUser(runAsUser): { dex+: { containerSecurityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { dex+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { dex+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    emptyDir: {
      // EmptyDir size limit for Dex server (default: `""` (defaults not set if not specified i.e. no size limit))
      //
      // Default: `""`
      withSizeLimit(sizeLimit): { dex+: { emptyDir+: { sizeLimit: sizeLimit } } },
    },
    image: {
      // Dex imagePullPolicy (default: `""` (defaults to global.image.imagePullPolicy))
      //
      // Default: `""`
      withImagePullPolicy(imagePullPolicy): { dex+: { image+: { imagePullPolicy: imagePullPolicy } } },
      // Dex image repository
      //
      // Default: `"ghcr.io/dexidp/dex"`
      withRepository(repository): { dex+: { image+: { repository: repository } } },
      // Dex image tag
      //
      // Default: `"v2.46.1"`
      withTag(tag): { dex+: { image+: { tag: tag } } },
    },
    initImage: {
      // Argo CD init image imagePullPolicy (default: `""` (defaults to global.image.imagePullPolicy))
      //
      // Default: `""`
      withImagePullPolicy(imagePullPolicy): { dex+: { initImage+: { imagePullPolicy: imagePullPolicy } } },
      // Argo CD init image repository (default: `""` (defaults to global.image.repository))
      //
      // Default: `""`
      withRepository(repository): { dex+: { initImage+: { repository: repository } } },
      // Argo CD init image resources (default: `{}` (defaults to dex.resources))
      withResources(resources): { dex+: { initImage+: { resources: resources } } },
      // Argo CD init image resources (default: `{}` (defaults to dex.resources))
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { dex+: { initImage+: { resources+: resources } } },
      // Argo CD init image tag (default: `""` (defaults to global.image.tag))
      //
      // Default: `""`
      withTag(tag): { dex+: { initImage+: { tag: tag } } },
    },
    livenessProbe: {
      // Enable Kubernetes liveness probe for Dex >= 2.28.0
      //
      // Default: `false`
      withEnabled(enabled): { dex+: { livenessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { dex+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Http path to use for the liveness probe
      //
      // Default: `"/healthz/live"`
      withHttpPath(httpPath): { dex+: { livenessProbe+: { httpPath: httpPath } } },
      // Http port to use for the liveness probe
      //
      // Default: `"metrics"`
      withHttpPort(httpPort): { dex+: { livenessProbe+: { httpPort: httpPort } } },
      // Scheme to use for for the liveness probe (can be HTTP or HTTPS)
      //
      // Default: `"HTTP"`
      withHttpScheme(httpScheme): { dex+: { livenessProbe+: { httpScheme: httpScheme } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { dex+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { dex+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { dex+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { dex+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { dex+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapEnvFrom(f): { dex+: { envFrom: std.map(f, super.envFrom) } },
    // Transforms each element using the function f.
    mapExtraArgs(f): { dex+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { dex+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { dex+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { dex+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { dex+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { dex+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { dex+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { dex+: { volumes: std.map(f, super.volumes) } },
    metrics: {
      service: {
        // Metrics service annotations
        withAnnotations(annotations): { dex+: { metrics+: { service+: { annotations: annotations } } } },
        // Metrics service annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { dex+: { metrics+: { service+: { annotations+: annotations } } } },
        // Metrics service labels
        withLabels(labels): { dex+: { metrics+: { service+: { labels: labels } } } },
        // Metrics service labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { dex+: { metrics+: { service+: { labels+: labels } } } },
        // Metrics service port name
        //
        // Default: `"http-metrics"`
        withPortName(portName): { dex+: { metrics+: { service+: { portName: portName } } } },
      },
      serviceMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { dex+: { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { dex+: { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        // Prometheus ServiceMonitor labels
        withAdditionalLabels(additionalLabels): { dex+: { metrics+: { serviceMonitor+: { additionalLabels: additionalLabels } } } },
        // Prometheus ServiceMonitor labels
        //
        // **Note:** This function merges passed data with existing values
        withAdditionalLabelsMixin(additionalLabels): { dex+: { metrics+: { serviceMonitor+: { additionalLabels+: additionalLabels } } } },
        // Prometheus ServiceMonitor annotations
        withAnnotations(annotations): { dex+: { metrics+: { serviceMonitor+: { annotations: annotations } } } },
        // Prometheus ServiceMonitor annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { dex+: { metrics+: { serviceMonitor+: { annotations+: annotations } } } },
        // Enable a prometheus ServiceMonitor
        //
        // Default: `false`
        withEnabled(enabled): { dex+: { metrics+: { serviceMonitor+: { enabled: enabled } } } },
        // When true, honorLabels preserves the metric’s labels when they collide with the target’s labels.
        //
        // Default: `false`
        withHonorLabels(honorLabels): { dex+: { metrics+: { serviceMonitor+: { honorLabels: honorLabels } } } },
        // Prometheus ServiceMonitor interval
        //
        // Default: `"30s"`
        withInterval(interval): { dex+: { metrics+: { serviceMonitor+: { interval: interval } } } },
        // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
        withMetricRelabelings(metricRelabelings): { dex+: { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
        //
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { dex+: { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus ServiceMonitor namespace
        //
        // Default: `""`
        withNamespace(namespace): { dex+: { metrics+: { serviceMonitor+: { namespace: namespace } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        withRelabelings(relabelings): { dex+: { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        //
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { dex+: { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus ServiceMonitor scheme
        //
        // Default: `""`
        withScheme(scheme): { dex+: { metrics+: { serviceMonitor+: { scheme: scheme } } } },
        // Prometheus ServiceMonitor selector
        withSelector(selector): { dex+: { metrics+: { serviceMonitor+: { selector: selector } } } },
        // Prometheus ServiceMonitor selector
        //
        // **Note:** This function merges passed data with existing values
        withSelectorMixin(selector): { dex+: { metrics+: { serviceMonitor+: { selector+: selector } } } },
        // Prometheus ServiceMonitor tlsConfig
        withTlsConfig(tlsConfig): { dex+: { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } } },
        // Prometheus ServiceMonitor tlsConfig
        //
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { dex+: { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } } },
      },
      // Deploy metrics service
      //
      // Default: `false`
      withEnabled(enabled): { dex+: { metrics+: { enabled: enabled } } },
      withService(service): { dex+: { metrics+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { dex+: { metrics+: { service+: service } } },
      withServiceMonitor(serviceMonitor): { dex+: { metrics+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { dex+: { metrics+: { serviceMonitor+: serviceMonitor } } },
    },
    networkPolicy: {
      // Default network policy rules used by Dex server (default: `false` (defaults to global.networkPolicy.create))
      //
      // Default: `false`
      withCreate(create): { dex+: { networkPolicy+: { create: create } } },
    },
    pdb: {
      // Annotations to be added to Dex server pdb
      withAnnotations(annotations): { dex+: { pdb+: { annotations: annotations } } },
      // Annotations to be added to Dex server pdb
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { dex+: { pdb+: { annotations+: annotations } } },
      // Deploy a [PodDisruptionBudget] for the Dex server
      //
      // Default: `false`
      withEnabled(enabled): { dex+: { pdb+: { enabled: enabled } } },
      // Labels to be added to Dex server pdb
      withLabels(labels): { dex+: { pdb+: { labels: labels } } },
      // Labels to be added to Dex server pdb
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { dex+: { pdb+: { labels+: labels } } },
      // Number of pods that are unavailable after eviction as number or percentage (eg.: 50%). Has higher precedence over `dex.pdb.minAvailable`
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { dex+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Number of pods that are available after eviction as number or percentage (eg.: 50%) (default: `""` (defaults to 0 if not specified))
      //
      // Default: `""`
      withMinAvailable(minAvailable): { dex+: { pdb+: { minAvailable: minAvailable } } },
      // Policy for evicting unhealthy (not ready) pods, either `IfHealthyBudget` or `AlwaysAllow` Defaults to `IfHealthyBudget` if not set
      //
      // Default: `""`
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { dex+: { pdb+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    readinessProbe: {
      // Enable Kubernetes readiness probe for Dex >= 2.28.0
      //
      // Default: `false`
      withEnabled(enabled): { dex+: { readinessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { dex+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Http path to use for the readiness probe
      //
      // Default: `"/healthz/ready"`
      withHttpPath(httpPath): { dex+: { readinessProbe+: { httpPath: httpPath } } },
      // Http port to use for the readiness probe
      //
      // Default: `"metrics"`
      withHttpPort(httpPort): { dex+: { readinessProbe+: { httpPort: httpPort } } },
      // Scheme to use for for the liveness probe (can be HTTP or HTTPS)
      //
      // Default: `"HTTP"`
      withHttpScheme(httpScheme): { dex+: { readinessProbe+: { httpScheme: httpScheme } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { dex+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { dex+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { dex+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { dex+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    serviceAccount: {
      // Annotations applied to created service account
      withAnnotations(annotations): { dex+: { serviceAccount+: { annotations: annotations } } },
      // Annotations applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { dex+: { serviceAccount+: { annotations+: annotations } } },
      // Automount API credentials for the Service Account
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { dex+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Create dex service account
      //
      // Default: `true`
      withCreate(create): { dex+: { serviceAccount+: { create: create } } },
      // Dex service account name
      //
      // Default: `"argocd-dex-server"`
      withName(name): { dex+: { serviceAccount+: { name: name } } },
    },
    startupProbe: {
      // Enable Kubernetes startup probe for Dex >= 2.28.0
      //
      // Default: `false`
      withEnabled(enabled): { dex+: { startupProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `20`
      withFailureThreshold(failureThreshold): { dex+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Http path to use for the startup probe
      //
      // Default: `"/healthz/ready"`
      withHttpPath(httpPath): { dex+: { startupProbe+: { httpPath: httpPath } } },
      // Http port to use for the startup probe
      //
      // Default: `"metrics"`
      withHttpPort(httpPort): { dex+: { startupProbe+: { httpPort: httpPort } } },
      // Scheme to use for the startup probe (can be HTTP or HTTPS)
      //
      // Default: `"HTTP"`
      withHttpScheme(httpScheme): { dex+: { startupProbe+: { httpScheme: httpScheme } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { dex+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { dex+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { dex+: { startupProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { dex+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    storage: {
      // Dex storage type. Renders the RBAC for `kubernetes` storage and validates `dex.replicas`. Only set it when `configs.cm.create` is false, so the chart cannot read `configs.cm."dex.config"`. (default: `""` (read from `storage.type` in `configs.cm."dex.config"`, `memory` when unset))
      //
      // Default: `""`
      withType(type): { dex+: { storage+: { type: type } } },
    },
    vpa: {
      // Transforms each element using the function f.
      mapRecommenders(f): { dex+: { vpa+: { recommenders: std.map(f, super.recommenders) } } },
      // Annotations to be added to Dex server vpa
      withAnnotations(annotations): { dex+: { vpa+: { annotations: annotations } } },
      // Annotations to be added to Dex server vpa
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { dex+: { vpa+: { annotations+: annotations } } },
      // Controls how VPA computes the recommended resources for Dex server container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      withContainerPolicy(containerPolicy): { dex+: { vpa+: { containerPolicy: containerPolicy } } },
      // Controls how VPA computes the recommended resources for Dex server container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      //
      // **Note:** This function merges passed data with existing values
      withContainerPolicyMixin(containerPolicy): { dex+: { vpa+: { containerPolicy+: containerPolicy } } },
      // Deploy a [VerticalPodAutoscaler](https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically/) for the Dex server
      //
      // Default: `false`
      withEnabled(enabled): { dex+: { vpa+: { enabled: enabled } } },
      // Labels to be added to Dex server vpa
      withLabels(labels): { dex+: { vpa+: { labels: labels } } },
      // Labels to be added to Dex server vpa
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { dex+: { vpa+: { labels+: labels } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      withRecommenders(recommenders): { dex+: { vpa+: { recommenders: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      //
      // **Note:** This function appends passed data to existing values
      withRecommendersMixin(recommenders): { dex+: { vpa+: { recommenders+: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      withStartupBoost(startupBoost): { dex+: { vpa+: { startupBoost: startupBoost } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      //
      // **Note:** This function merges passed data with existing values
      withStartupBoostMixin(startupBoost): { dex+: { vpa+: { startupBoost+: startupBoost } } },
      // One of the VPA operation modes Ref: https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically Note: Recreate update mode requires more than one replica unless the min-replicas VPA controller flag is overridden
      //
      // Default: `"Initial"`
      withUpdateMode(updateMode): { dex+: { vpa+: { updateMode: updateMode } } },
    },
    // Assign custom [affinity] rules to the deployment (default: `{}` (defaults to global.affinity preset))
    withAffinity(affinity): { dex+: { affinity: affinity } },
    // Assign custom [affinity] rules to the deployment (default: `{}` (defaults to global.affinity preset))
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { dex+: { affinity+: affinity } },
    // Automount API credentials for the Service Account into the pod.
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { dex+: { automountServiceAccountToken: automountServiceAccountToken } },
    withCertificateSecret(certificateSecret): { dex+: { certificateSecret: certificateSecret } },
    // **Note:** This function merges passed data with existing values
    withCertificateSecretMixin(certificateSecret): { dex+: { certificateSecret+: certificateSecret } },
    withContainerPorts(containerPorts): { dex+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { dex+: { containerPorts+: containerPorts } },
    // Dex container-level security context (default: See [values.yaml])
    withContainerSecurityContext(containerSecurityContext): { dex+: { containerSecurityContext: containerSecurityContext } },
    // Dex container-level security context (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { dex+: { containerSecurityContext+: containerSecurityContext } },
    // Annotations to be added to the Dex server Deployment
    withDeploymentAnnotations(deploymentAnnotations): { dex+: { deploymentAnnotations: deploymentAnnotations } },
    // Annotations to be added to the Dex server Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { dex+: { deploymentAnnotations+: deploymentAnnotations } },
    // Labels for the Dex server Deployment
    withDeploymentLabels(deploymentLabels): { dex+: { deploymentLabels: deploymentLabels } },
    // Labels for the Dex server Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentLabelsMixin(deploymentLabels): { dex+: { deploymentLabels+: deploymentLabels } },
    // Deployment strategy to be added to the Dex server Deployment
    withDeploymentStrategy(deploymentStrategy): { dex+: { deploymentStrategy: deploymentStrategy } },
    // Deployment strategy to be added to the Dex server Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentStrategyMixin(deploymentStrategy): { dex+: { deploymentStrategy+: deploymentStrategy } },
    // [DNS configuration]
    withDnsConfig(dnsConfig): { dex+: { dnsConfig: dnsConfig } },
    // [DNS configuration]
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { dex+: { dnsConfig+: dnsConfig } },
    // Alternative DNS policy for Dex server pods
    //
    // Default: `"ClusterFirst"`
    withDnsPolicy(dnsPolicy): { dex+: { dnsPolicy: dnsPolicy } },
    withEmptyDir(emptyDir): { dex+: { emptyDir: emptyDir } },
    // **Note:** This function merges passed data with existing values
    withEmptyDirMixin(emptyDir): { dex+: { emptyDir+: emptyDir } },
    // Enable dex
    //
    // Default: `true`
    withEnabled(enabled): { dex+: { enabled: enabled } },
    // Environment variables to pass to the Dex server
    withEnv(env): { dex+: { env: if std.isArray(v=env) then env else [env] } },
    // envFrom to pass to the Dex server (default: `[]` (See [values.yaml]))
    withEnvFrom(envFrom): { dex+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // envFrom to pass to the Dex server (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withEnvFromMixin(envFrom): { dex+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Environment variables to pass to the Dex server
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { dex+: { env+: if std.isArray(v=env) then env else [env] } },
    // Volume sources for `staticFiles`, `dexConfig`. Unset entries use the component emptyDir settings.
    withExistingVolumes(existingVolumes): { dex+: { existingVolumes: existingVolumes } },
    // Volume sources for `staticFiles`, `dexConfig`. Unset entries use the component emptyDir settings.
    //
    // **Note:** This function merges passed data with existing values
    withExistingVolumesMixin(existingVolumes): { dex+: { existingVolumes+: existingVolumes } },
    // Additional command line arguments to pass to the Dex server
    withExtraArgs(extraArgs): { dex+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional command line arguments to pass to the Dex server
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { dex+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional containers to be added to the dex pod Note: Supports use of custom Helm templates
    withExtraContainers(extraContainers): { dex+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Additional containers to be added to the dex pod Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { dex+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withImage(image): { dex+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { dex+: { image+: image } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    withImagePullSecrets(imagePullSecrets): { dex+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { dex+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Init containers to add to the dex pod Note: Supports use of custom Helm templates
    withInitContainers(initContainers): { dex+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Init containers to add to the dex pod Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { dex+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    withInitImage(initImage): { dex+: { initImage: initImage } },
    // **Note:** This function merges passed data with existing values
    withInitImageMixin(initImage): { dex+: { initImage+: initImage } },
    withLivenessProbe(livenessProbe): { dex+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { dex+: { livenessProbe+: livenessProbe } },
    withMetrics(metrics): { dex+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { dex+: { metrics+: metrics } },
    // Dex name
    //
    // Default: `"dex-server"`
    withName(name): { dex+: { name: name } },
    withNetworkPolicy(networkPolicy): { dex+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { dex+: { networkPolicy+: networkPolicy } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    withNodeSelector(nodeSelector): { dex+: { nodeSelector: nodeSelector } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { dex+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { dex+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { dex+: { pdb+: pdb } },
    // Annotations to be added to the Dex server pods
    withPodAnnotations(podAnnotations): { dex+: { podAnnotations: podAnnotations } },
    // Annotations to be added to the Dex server pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { dex+: { podAnnotations+: podAnnotations } },
    // Labels to be added to the Dex server pods
    withPodLabels(podLabels): { dex+: { podLabels: podLabels } },
    // Labels to be added to the Dex server pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { dex+: { podLabels+: podLabels } },
    // Priority class for the dex pods (default: `""` (defaults to global.priorityClassName))
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { dex+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { dex+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { dex+: { readinessProbe+: readinessProbe } },
    // The number of Dex server pods to run Values above 1 need a persistent storage backend in `configs.cm."dex.config"`, the in-memory default does not share state.
    //
    // Default: `1`
    withReplicas(replicas): { dex+: { replicas: replicas } },
    // Resource limits and requests for dex
    withResources(resources): { dex+: { resources: resources } },
    // Resource limits and requests for dex
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { dex+: { resources+: resources } },
    // Runtime class name for Dex (default: `""` (defaults to global.runtimeClassName))
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { dex+: { runtimeClassName: runtimeClassName } },
    withServiceAccount(serviceAccount): { dex+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { dex+: { serviceAccount+: serviceAccount } },
    // Service port for gRPC access
    //
    // Default: `5557`
    withServicePortGrpc(servicePortGrpc): { dex+: { servicePortGrpc: servicePortGrpc } },
    // Service port name for gRPC access
    //
    // Default: `"grpc"`
    withServicePortGrpcName(servicePortGrpcName): { dex+: { servicePortGrpcName: servicePortGrpcName } },
    // Service port for HTTP access
    //
    // Default: `5556`
    withServicePortHttp(servicePortHttp): { dex+: { servicePortHttp: servicePortHttp } },
    // Service port name for HTTP access
    //
    // Default: `"http"`
    withServicePortHttpName(servicePortHttpName): { dex+: { servicePortHttpName: servicePortHttpName } },
    // Service port for metrics access
    //
    // Default: `5558`
    withServicePortMetrics(servicePortMetrics): { dex+: { servicePortMetrics: servicePortMetrics } },
    withStartupProbe(startupProbe): { dex+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { dex+: { startupProbe+: startupProbe } },
    withStorage(storage): { dex+: { storage: storage } },
    // **Note:** This function merges passed data with existing values
    withStorageMixin(storage): { dex+: { storage+: storage } },
    // terminationGracePeriodSeconds for container lifecycle hook
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { dex+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    withTolerations(tolerations): { dex+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { dex+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Assign custom [TopologySpreadConstraints] rules to dex (default: `[]` (defaults to global.topologySpreadConstraints))
    withTopologySpreadConstraints(topologySpreadConstraints): { dex+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Assign custom [TopologySpreadConstraints] rules to dex (default: `[]` (defaults to global.topologySpreadConstraints))
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { dex+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Additional volumeMounts to the dex main container
    withVolumeMounts(volumeMounts): { dex+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumeMounts to the dex main container
    //
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { dex+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumes to the dex pod
    withVolumes(volumes): { dex+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Additional volumes to the dex pod
    //
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { dex+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
    withVpa(vpa): { dex+: { vpa: vpa } },
    // **Note:** This function merges passed data with existing values
    withVpaMixin(vpa): { dex+: { vpa+: vpa } },
  },
  externalRedis: {
    // The name of an existing secret with Redis (must contain key `redis-password`. And should contain `redis-username` if username is not `default`) and Sentinel credentials. When it's set, the `externalRedis.username` and `externalRedis.password` parameters are ignored
    //
    // Default: `""`
    withExistingSecret(existingSecret): { externalRedis+: { existingSecret: existingSecret } },
    // External Redis server host
    //
    // Default: `""`
    withHost(host): { externalRedis+: { host: host } },
    // External Redis password
    //
    // Default: `""`
    withPassword(password): { externalRedis+: { password: password } },
    // External Redis server port
    //
    // Default: `6379`
    withPort(port): { externalRedis+: { port: port } },
    // External Redis Secret annotations
    withSecretAnnotations(secretAnnotations): { externalRedis+: { secretAnnotations: secretAnnotations } },
    // External Redis Secret annotations
    //
    // **Note:** This function merges passed data with existing values
    withSecretAnnotationsMixin(secretAnnotations): { externalRedis+: { secretAnnotations+: secretAnnotations } },
    // External Redis username
    //
    // Default: `""`
    withUsername(username): { externalRedis+: { username: username } },
  },
  global: {
    affinity: {
      nodeAffinity: {
        // Transforms each element using the function f.
        mapMatchExpressions(f): { global+: { affinity+: { nodeAffinity+: { matchExpressions: std.map(f, super.matchExpressions) } } } },
        // Default match expressions for node affinity
        withMatchExpressions(matchExpressions): { global+: { affinity+: { nodeAffinity+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } } },
        // Default match expressions for node affinity
        //
        // **Note:** This function appends passed data to existing values
        withMatchExpressionsMixin(matchExpressions): { global+: { affinity+: { nodeAffinity+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } } },
        // Default node affinity rules. Either: `none`, `soft` or `hard`
        //
        // Default: `"hard"`
        withType(type): { global+: { affinity+: { nodeAffinity+: { type: type } } } },
      },
      withNodeAffinity(nodeAffinity): { global+: { affinity+: { nodeAffinity: nodeAffinity } } },
      // **Note:** This function merges passed data with existing values
      withNodeAffinityMixin(nodeAffinity): { global+: { affinity+: { nodeAffinity+: nodeAffinity } } },
      // Default pod anti-affinity rules. Either: `none`, `soft` or `hard`
      //
      // Default: `"soft"`
      withPodAntiAffinity(podAntiAffinity): { global+: { affinity+: { podAntiAffinity: podAntiAffinity } } },
    },
    dualStack: {
      // Transforms each element using the function f.
      mapIpFamilies(f): { global+: { dualStack+: { ipFamilies: std.map(f, super.ipFamilies) } } },
      // IP families that should be supported and the order in which they should be applied to ClusterIP as well. Can be IPv4 and/or IPv6.
      withIpFamilies(ipFamilies): { global+: { dualStack+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // IP families that should be supported and the order in which they should be applied to ClusterIP as well. Can be IPv4 and/or IPv6.
      //
      // **Note:** This function appends passed data to existing values
      withIpFamiliesMixin(ipFamilies): { global+: { dualStack+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } } },
      // IP family policy to configure dual-stack see [Configure dual-stack](https://kubernetes.io/docs/concepts/services-networking/dual-stack/#services)
      //
      // Default: `""`
      withIpFamilyPolicy(ipFamilyPolicy): { global+: { dualStack+: { ipFamilyPolicy: ipFamilyPolicy } } },
    },
    image: {
      // If defined, a imagePullPolicy applied to all Argo CD deployments
      //
      // Default: `"IfNotPresent"`
      withImagePullPolicy(imagePullPolicy): { global+: { image+: { imagePullPolicy: imagePullPolicy } } },
      // If defined, a repository applied to all Argo CD deployments
      //
      // Default: `"quay.io/argoproj/argocd"`
      withRepository(repository): { global+: { image+: { repository: repository } } },
      // Overrides the global Argo CD image tag whose default is the chart appVersion
      //
      // Default: `""`
      withTag(tag): { global+: { image+: { tag: tag } } },
    },
    logging: {
      // Set the global logging format. Either: `text` or `json`
      //
      // Default: `"text"`
      withFormat(format): { global+: { logging+: { format: format } } },
      // Set the global logging level. One of: `debug`, `info`, `warn` or `error`
      //
      // Default: `"info"`
      withLevel(level): { global+: { logging+: { level: level } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { global+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { global+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { global+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapHostAliases(f): { global+: { hostAliases: std.map(f, super.hostAliases) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { global+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapTolerations(f): { global+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { global+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    networkPolicy: {
      // Create NetworkPolicy objects for all components
      //
      // Default: `true`
      withCreate(create): { global+: { networkPolicy+: { create: create } } },
      // Default deny all ingress traffic
      //
      // Default: `false`
      withDefaultDenyIngress(defaultDenyIngress): { global+: { networkPolicy+: { defaultDenyIngress: defaultDenyIngress } } },
      // Namespace selector for metrics
      withMetricsNamespaceSelector(metricsNamespaceSelector): { global+: { networkPolicy+: { metricsNamespaceSelector: metricsNamespaceSelector } } },
      // Namespace selector for metrics
      //
      // **Note:** This function merges passed data with existing values
      withMetricsNamespaceSelectorMixin(metricsNamespaceSelector): { global+: { networkPolicy+: { metricsNamespaceSelector+: metricsNamespaceSelector } } },
    },
    // Default node selector for all components
    nodeSelector: {
      // Default: `"linux"`
      withKubernetesIoOs(kubernetesIoOs): { global+: { nodeSelector+: { 'kubernetes.io/os': kubernetesIoOs } } },
    },
    // Toggle and define pod-level security context. (default: See [values.yaml])
    securityContext: {
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { global+: { securityContext+: { seccompProfile+: { type: type } } } },
      },
      withSeccompProfile(seccompProfile): { global+: { securityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { global+: { securityContext+: { seccompProfile+: seccompProfile } } },
    },
    // Add Prometheus scrape annotations to all metrics services. This can be used as an alternative to the ServiceMonitors.
    //
    // Default: `false`
    withAddPrometheusAnnotations(addPrometheusAnnotations): { global+: { addPrometheusAnnotations: addPrometheusAnnotations } },
    // Common labels for the all resources
    withAdditionalLabels(additionalLabels): { global+: { additionalLabels: additionalLabels } },
    // Common labels for the all resources
    //
    // **Note:** This function merges passed data with existing values
    withAdditionalLabelsMixin(additionalLabels): { global+: { additionalLabels+: additionalLabels } },
    withAffinity(affinity): { global+: { affinity: affinity } },
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { global+: { affinity+: affinity } },
    // Annotations for the all deployed Certificates
    withCertificateAnnotations(certificateAnnotations): { global+: { certificateAnnotations: certificateAnnotations } },
    // Annotations for the all deployed Certificates
    //
    // **Note:** This function merges passed data with existing values
    withCertificateAnnotationsMixin(certificateAnnotations): { global+: { certificateAnnotations+: certificateAnnotations } },
    // Annotations for the all deployed Deployments
    withDeploymentAnnotations(deploymentAnnotations): { global+: { deploymentAnnotations: deploymentAnnotations } },
    // Annotations for the all deployed Deployments
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { global+: { deploymentAnnotations+: deploymentAnnotations } },
    // Labels for the all deployed Deployments
    withDeploymentLabels(deploymentLabels): { global+: { deploymentLabels: deploymentLabels } },
    // Labels for the all deployed Deployments
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentLabelsMixin(deploymentLabels): { global+: { deploymentLabels+: deploymentLabels } },
    // Deployment strategy for the all deployed Deployments
    withDeploymentStrategy(deploymentStrategy): { global+: { deploymentStrategy: deploymentStrategy } },
    // Deployment strategy for the all deployed Deployments
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentStrategyMixin(deploymentStrategy): { global+: { deploymentStrategy+: deploymentStrategy } },
    // Default domain used by all components Used for ingresses, certificates, SSO, notifications, etc.
    //
    // Default: `"argocd.example.com"`
    withDomain(domain): { global+: { domain: domain } },
    withDualStack(dualStack): { global+: { dualStack: dualStack } },
    // **Note:** This function merges passed data with existing values
    withDualStackMixin(dualStack): { global+: { dualStack+: dualStack } },
    // Environment variables to pass to all deployed Deployments
    withEnv(env): { global+: { env: if std.isArray(v=env) then env else [env] } },
    // Environment variables to pass to all deployed Deployments
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { global+: { env+: if std.isArray(v=env) then env else [env] } },
    // Extra volume mounts to add to all deployed Deployments and StatefulSets
    withExtraVolumeMounts(extraVolumeMounts): { global+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volume mounts to add to all deployed Deployments and StatefulSets
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { global+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // Extra volumes to add to all deployed Deployments and StatefulSets
    withExtraVolumes(extraVolumes): { global+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Extra volumes to add to all deployed Deployments and StatefulSets
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { global+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // Mapping between IP and hostnames that will be injected as entries in the pod's hosts files
    withHostAliases(hostAliases): { global+: { hostAliases: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    // Mapping between IP and hostnames that will be injected as entries in the pod's hosts files
    //
    // **Note:** This function appends passed data to existing values
    withHostAliasesMixin(hostAliases): { global+: { hostAliases+: if std.isArray(v=hostAliases) then hostAliases else [hostAliases] } },
    withImage(image): { global+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { global+: { image+: image } },
    // Secrets with credentials to pull images from a private registry
    withImagePullSecrets(imagePullSecrets): { global+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Secrets with credentials to pull images from a private registry
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { global+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    withLogging(logging): { global+: { logging: logging } },
    // **Note:** This function merges passed data with existing values
    withLoggingMixin(logging): { global+: { logging+: logging } },
    withNetworkPolicy(networkPolicy): { global+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { global+: { networkPolicy+: networkPolicy } },
    // Default node selector for all components
    withNodeSelector(nodeSelector): { global+: { nodeSelector: nodeSelector } },
    // Default node selector for all components
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { global+: { nodeSelector+: nodeSelector } },
    // Annotations for the all deployed pods
    withPodAnnotations(podAnnotations): { global+: { podAnnotations: podAnnotations } },
    // Annotations for the all deployed pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { global+: { podAnnotations+: podAnnotations } },
    // Labels for the all deployed pods
    withPodLabels(podLabels): { global+: { podLabels: podLabels } },
    // Labels for the all deployed pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { global+: { podLabels+: podLabels } },
    // Default priority class for all components
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { global+: { priorityClassName: priorityClassName } },
    // Number of old deployment ReplicaSets to retain. The rest will be garbage collected.
    //
    // Default: `3`
    withRevisionHistoryLimit(revisionHistoryLimit): { global+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Runtime class name for all components
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { global+: { runtimeClassName: runtimeClassName } },
    // Toggle and define pod-level security context. (default: See [values.yaml])
    withSecurityContext(securityContext): { global+: { securityContext: securityContext } },
    // Toggle and define pod-level security context. (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { global+: { securityContext+: securityContext } },
    // Annotations for the all deployed Statefulsets
    withStatefulsetAnnotations(statefulsetAnnotations): { global+: { statefulsetAnnotations: statefulsetAnnotations } },
    // Annotations for the all deployed Statefulsets
    //
    // **Note:** This function merges passed data with existing values
    withStatefulsetAnnotationsMixin(statefulsetAnnotations): { global+: { statefulsetAnnotations+: statefulsetAnnotations } },
    // Labels for the all deployed Statefulsets
    withStatefulsetLabels(statefulsetLabels): { global+: { statefulsetLabels: statefulsetLabels } },
    // Labels for the all deployed Statefulsets
    //
    // **Note:** This function merges passed data with existing values
    withStatefulsetLabelsMixin(statefulsetLabels): { global+: { statefulsetLabels+: statefulsetLabels } },
    // Default tolerations for all components
    withTolerations(tolerations): { global+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Default tolerations for all components
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { global+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Default [TopologySpreadConstraints] rules for all components Ref: https://kubernetes.io/docs/concepts/scheduling-eviction/topology-spread-constraints/ If labelSelector is left out, it will default to the labelSelector of the component
    withTopologySpreadConstraints(topologySpreadConstraints): { global+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Default [TopologySpreadConstraints] rules for all components Ref: https://kubernetes.io/docs/concepts/scheduling-eviction/topology-spread-constraints/ If labelSelector is left out, it will default to the labelSelector of the component
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { global+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
  },
  notifications: {
    clusterRoleRules: {
      // Transforms each element using the function f.
      mapRules(f): { notifications+: { clusterRoleRules+: { rules: std.map(f, super.rules) } } },
      // Create the notifications controller's ClusterRole and ClusterRoleBinding when no automatic condition applies
      //
      // Default: `false`
      withEnabled(enabled): { notifications+: { clusterRoleRules+: { enabled: enabled } } },
      // List of custom rules for the notifications controller's ClusterRole resource
      withRules(rules): { notifications+: { clusterRoleRules+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // List of custom rules for the notifications controller's ClusterRole resource
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { notifications+: { clusterRoleRules+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    cm: {
      // Whether helm chart creates notifications controller config map
      //
      // Default: `true`
      withCreate(create): { notifications+: { cm+: { create: create } } },
    },
    containerPorts: {
      // Metrics container port
      //
      // Default: `9001`
      withMetrics(metrics): { notifications+: { containerPorts+: { metrics: metrics } } },
    },
    // Notification controller container-level security Context (default: See [values.yaml])
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { notifications+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { notifications+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { notifications+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { notifications+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { notifications+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { notifications+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { notifications+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { notifications+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { notifications+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      withSeccompProfile(seccompProfile): { notifications+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { notifications+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    // Deployment strategy to be added to the notifications controller Deployment
    deploymentStrategy: {
      // Default: `"Recreate"`
      withType(type): { notifications+: { deploymentStrategy+: { type: type } } },
    },
    image: {
      // Image pull policy for the notifications controller (default: `""` (defaults to global.image.imagePullPolicy))
      //
      // Default: `""`
      withImagePullPolicy(imagePullPolicy): { notifications+: { image+: { imagePullPolicy: imagePullPolicy } } },
      // Repository to use for the notifications controller (default: `""` (defaults to global.image.repository))
      //
      // Default: `""`
      withRepository(repository): { notifications+: { image+: { repository: repository } } },
      // Tag to use for the notifications controller (default: `""` (defaults to global.image.tag))
      //
      // Default: `""`
      withTag(tag): { notifications+: { image+: { tag: tag } } },
    },
    livenessProbe: {
      // Enable Kubernetes liveness probe for notifications controller Pods
      //
      // Default: `false`
      withEnabled(enabled): { notifications+: { livenessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { notifications+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { notifications+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { notifications+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { notifications+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { notifications+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { notifications+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { notifications+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapExtraEnv(f): { notifications+: { extraEnv: std.map(f, super.extraEnv) } },
    // Transforms each element using the function f.
    mapExtraEnvFrom(f): { notifications+: { extraEnvFrom: std.map(f, super.extraEnvFrom) } },
    // Transforms each element using the function f.
    mapExtraVolumeMounts(f): { notifications+: { extraVolumeMounts: std.map(f, super.extraVolumeMounts) } },
    // Transforms each element using the function f.
    mapExtraVolumes(f): { notifications+: { extraVolumes: std.map(f, super.extraVolumes) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { notifications+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { notifications+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapSubscriptions(f): { notifications+: { subscriptions: std.map(f, super.subscriptions) } },
    // Transforms each element using the function f.
    mapTolerations(f): { notifications+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { notifications+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    metrics: {
      service: {
        // Metrics service annotations
        withAnnotations(annotations): { notifications+: { metrics+: { service+: { annotations: annotations } } } },
        // Metrics service annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { notifications+: { metrics+: { service+: { annotations+: annotations } } } },
        // Metrics service clusterIP. `None` makes a "headless service" (no virtual IP)
        //
        // Default: `""`
        withClusterIP(clusterIP): { notifications+: { metrics+: { service+: { clusterIP: clusterIP } } } },
        // Metrics service labels
        withLabels(labels): { notifications+: { metrics+: { service+: { labels: labels } } } },
        // Metrics service labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { notifications+: { metrics+: { service+: { labels+: labels } } } },
        // Metrics service port name
        //
        // Default: `"http-metrics"`
        withPortName(portName): { notifications+: { metrics+: { service+: { portName: portName } } } },
        // Metrics service type
        //
        // Default: `"ClusterIP"`
        withType(type): { notifications+: { metrics+: { service+: { type: type } } } },
      },
      serviceMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { notifications+: { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { notifications+: { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        // Prometheus ServiceMonitor labels
        withAdditionalLabels(additionalLabels): { notifications+: { metrics+: { serviceMonitor+: { additionalLabels: additionalLabels } } } },
        // Prometheus ServiceMonitor labels
        //
        // **Note:** This function merges passed data with existing values
        withAdditionalLabelsMixin(additionalLabels): { notifications+: { metrics+: { serviceMonitor+: { additionalLabels+: additionalLabels } } } },
        // Prometheus ServiceMonitor annotations
        withAnnotations(annotations): { notifications+: { metrics+: { serviceMonitor+: { annotations: annotations } } } },
        // Prometheus ServiceMonitor annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { notifications+: { metrics+: { serviceMonitor+: { annotations+: annotations } } } },
        // Enable a prometheus ServiceMonitor
        //
        // Default: `false`
        withEnabled(enabled): { notifications+: { metrics+: { serviceMonitor+: { enabled: enabled } } } },
        // When true, honorLabels preserves the metric’s labels when they collide with the target’s labels.
        //
        // Default: `false`
        withHonorLabels(honorLabels): { notifications+: { metrics+: { serviceMonitor+: { honorLabels: honorLabels } } } },
        // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
        withMetricRelabelings(metricRelabelings): { notifications+: { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
        //
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { notifications+: { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        withRelabelings(relabelings): { notifications+: { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        //
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { notifications+: { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus ServiceMonitor scheme
        //
        // Default: `""`
        withScheme(scheme): { notifications+: { metrics+: { serviceMonitor+: { scheme: scheme } } } },
        // Prometheus ServiceMonitor selector
        withSelector(selector): { notifications+: { metrics+: { serviceMonitor+: { selector: selector } } } },
        // Prometheus ServiceMonitor selector
        //
        // **Note:** This function merges passed data with existing values
        withSelectorMixin(selector): { notifications+: { metrics+: { serviceMonitor+: { selector+: selector } } } },
        // Prometheus ServiceMonitor tlsConfig
        withTlsConfig(tlsConfig): { notifications+: { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } } },
        // Prometheus ServiceMonitor tlsConfig
        //
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { notifications+: { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } } },
      },
      // Enables prometheus metrics server
      //
      // Default: `false`
      withEnabled(enabled): { notifications+: { metrics+: { enabled: enabled } } },
      // Metrics port
      //
      // Default: `9001`
      withPort(port): { notifications+: { metrics+: { port: port } } },
      withService(service): { notifications+: { metrics+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { notifications+: { metrics+: { service+: service } } },
      withServiceMonitor(serviceMonitor): { notifications+: { metrics+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { notifications+: { metrics+: { serviceMonitor+: serviceMonitor } } },
    },
    networkPolicy: {
      // Default network policy rules used by notifications controller (default: `false` (defaults to global.networkPolicy.create))
      //
      // Default: `false`
      withCreate(create): { notifications+: { networkPolicy+: { create: create } } },
    },
    pdb: {
      // Annotations to be added to notifications controller pdb
      withAnnotations(annotations): { notifications+: { pdb+: { annotations: annotations } } },
      // Annotations to be added to notifications controller pdb
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { notifications+: { pdb+: { annotations+: annotations } } },
      // Deploy a [PodDisruptionBudget] for the notifications controller
      //
      // Default: `false`
      withEnabled(enabled): { notifications+: { pdb+: { enabled: enabled } } },
      // Labels to be added to notifications controller pdb
      withLabels(labels): { notifications+: { pdb+: { labels: labels } } },
      // Labels to be added to notifications controller pdb
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { notifications+: { pdb+: { labels+: labels } } },
      // Number of pods that are unavailable after eviction as number or percentage (eg.: 50%). Has higher precedence over `notifications.pdb.minAvailable`
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { notifications+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Number of pods that are available after eviction as number or percentage (eg.: 50%) (default: `""` (defaults to 0 if not specified))
      //
      // Default: `""`
      withMinAvailable(minAvailable): { notifications+: { pdb+: { minAvailable: minAvailable } } },
      // Policy for evicting unhealthy (not ready) pods, either `IfHealthyBudget` or `AlwaysAllow` Defaults to `IfHealthyBudget` if not set
      //
      // Default: `""`
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { notifications+: { pdb+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    readinessProbe: {
      // Enable Kubernetes liveness probe for notifications controller Pods
      //
      // Default: `false`
      withEnabled(enabled): { notifications+: { readinessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { notifications+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { notifications+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { notifications+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { notifications+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { notifications+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    secret: {
      // key:value pairs of annotations to be added to the secret
      withAnnotations(annotations): { notifications+: { secret+: { annotations: annotations } } },
      // key:value pairs of annotations to be added to the secret
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { notifications+: { secret+: { annotations+: annotations } } },
      // Whether helm chart creates notifications controller secret If true, will create a secret with the name below. Otherwise, will assume existence of a secret with that name.
      //
      // Default: `true`
      withCreate(create): { notifications+: { secret+: { create: create } } },
      // Generic key:value pairs to be inserted into the secret Can be used for templates, notification services etc. Some examples given below. For more information: https://argo-cd.readthedocs.io/en/stable/operator-manual/notifications/services/overview/
      withItems(items): { notifications+: { secret+: { items: items } } },
      // Generic key:value pairs to be inserted into the secret Can be used for templates, notification services etc. Some examples given below. For more information: https://argo-cd.readthedocs.io/en/stable/operator-manual/notifications/services/overview/
      //
      // **Note:** This function merges passed data with existing values
      withItemsMixin(items): { notifications+: { secret+: { items+: items } } },
      // key:value pairs of labels to be added to the secret
      withLabels(labels): { notifications+: { secret+: { labels: labels } } },
      // key:value pairs of labels to be added to the secret
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { notifications+: { secret+: { labels+: labels } } },
      // notifications controller Secret name
      //
      // Default: `"argocd-notifications-secret"`
      withName(name): { notifications+: { secret+: { name: name } } },
    },
    serviceAccount: {
      // Annotations applied to created service account
      withAnnotations(annotations): { notifications+: { serviceAccount+: { annotations: annotations } } },
      // Annotations applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { notifications+: { serviceAccount+: { annotations+: annotations } } },
      // Automount API credentials for the Service Account
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { notifications+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Create notifications controller service account
      //
      // Default: `true`
      withCreate(create): { notifications+: { serviceAccount+: { create: create } } },
      // Labels applied to created service account
      withLabels(labels): { notifications+: { serviceAccount+: { labels: labels } } },
      // Labels applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { notifications+: { serviceAccount+: { labels+: labels } } },
      // Notification controller service account name
      //
      // Default: `"argocd-notifications-controller"`
      withName(name): { notifications+: { serviceAccount+: { name: name } } },
    },
    startupProbe: {
      // Enable Kubernetes startup probe for notifications controller Pods
      //
      // Default: `false`
      withEnabled(enabled): { notifications+: { startupProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `20`
      withFailureThreshold(failureThreshold): { notifications+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { notifications+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { notifications+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { notifications+: { startupProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { notifications+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    vpa: {
      // Transforms each element using the function f.
      mapRecommenders(f): { notifications+: { vpa+: { recommenders: std.map(f, super.recommenders) } } },
      // Annotations to be added to notifications controller vpa
      withAnnotations(annotations): { notifications+: { vpa+: { annotations: annotations } } },
      // Annotations to be added to notifications controller vpa
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { notifications+: { vpa+: { annotations+: annotations } } },
      // Controls how VPA computes the recommended resources for notifications controller container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      withContainerPolicy(containerPolicy): { notifications+: { vpa+: { containerPolicy: containerPolicy } } },
      // Controls how VPA computes the recommended resources for notifications controller container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      //
      // **Note:** This function merges passed data with existing values
      withContainerPolicyMixin(containerPolicy): { notifications+: { vpa+: { containerPolicy+: containerPolicy } } },
      // Deploy a [VerticalPodAutoscaler](https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically/) for the notifications controller
      //
      // Default: `false`
      withEnabled(enabled): { notifications+: { vpa+: { enabled: enabled } } },
      // Labels to be added to notifications controller vpa
      withLabels(labels): { notifications+: { vpa+: { labels: labels } } },
      // Labels to be added to notifications controller vpa
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { notifications+: { vpa+: { labels+: labels } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      withRecommenders(recommenders): { notifications+: { vpa+: { recommenders: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      //
      // **Note:** This function appends passed data to existing values
      withRecommendersMixin(recommenders): { notifications+: { vpa+: { recommenders+: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      withStartupBoost(startupBoost): { notifications+: { vpa+: { startupBoost: startupBoost } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      //
      // **Note:** This function merges passed data with existing values
      withStartupBoostMixin(startupBoost): { notifications+: { vpa+: { startupBoost+: startupBoost } } },
      // One of the VPA operation modes Ref: https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically Note: Recreate update mode requires more than one replica unless the min-replicas VPA controller flag is overridden
      //
      // Default: `"Initial"`
      withUpdateMode(updateMode): { notifications+: { vpa+: { updateMode: updateMode } } },
    },
    // Assign custom [affinity] rules (default: `{}` (defaults to global.affinity preset))
    withAffinity(affinity): { notifications+: { affinity: affinity } },
    // Assign custom [affinity] rules (default: `{}` (defaults to global.affinity preset))
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { notifications+: { affinity+: affinity } },
    // Argo CD dashboard url; used in place of {{.context.argocdUrl}} in templates (default: `""` (defaults to https://`global.domain`))
    //
    // Default: `""`
    withArgocdUrl(argocdUrl): { notifications+: { argocdUrl: argocdUrl } },
    // Automount API credentials for the Service Account into the pod.
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { notifications+: { automountServiceAccountToken: automountServiceAccountToken } },
    withClusterRoleRules(clusterRoleRules): { notifications+: { clusterRoleRules: clusterRoleRules } },
    // **Note:** This function merges passed data with existing values
    withClusterRoleRulesMixin(clusterRoleRules): { notifications+: { clusterRoleRules+: clusterRoleRules } },
    withCm(cm): { notifications+: { cm: cm } },
    // **Note:** This function merges passed data with existing values
    withCmMixin(cm): { notifications+: { cm+: cm } },
    withContainerPorts(containerPorts): { notifications+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { notifications+: { containerPorts+: containerPorts } },
    // Notification controller container-level security Context (default: See [values.yaml])
    withContainerSecurityContext(containerSecurityContext): { notifications+: { containerSecurityContext: containerSecurityContext } },
    // Notification controller container-level security Context (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { notifications+: { containerSecurityContext+: containerSecurityContext } },
    // Define user-defined context For more information: https://argo-cd.readthedocs.io/en/stable/operator-manual/notifications/templates/#defining-user-defined-context
    withContext(context): { notifications+: { context: context } },
    // Define user-defined context For more information: https://argo-cd.readthedocs.io/en/stable/operator-manual/notifications/templates/#defining-user-defined-context
    //
    // **Note:** This function merges passed data with existing values
    withContextMixin(context): { notifications+: { context+: context } },
    // Annotations to be applied to the notifications controller Deployment
    withDeploymentAnnotations(deploymentAnnotations): { notifications+: { deploymentAnnotations: deploymentAnnotations } },
    // Annotations to be applied to the notifications controller Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { notifications+: { deploymentAnnotations+: deploymentAnnotations } },
    // Labels for the notifications controller Deployment
    withDeploymentLabels(deploymentLabels): { notifications+: { deploymentLabels: deploymentLabels } },
    // Labels for the notifications controller Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentLabelsMixin(deploymentLabels): { notifications+: { deploymentLabels+: deploymentLabels } },
    // Deployment strategy to be added to the notifications controller Deployment
    withDeploymentStrategy(deploymentStrategy): { notifications+: { deploymentStrategy: deploymentStrategy } },
    // Deployment strategy to be added to the notifications controller Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentStrategyMixin(deploymentStrategy): { notifications+: { deploymentStrategy+: deploymentStrategy } },
    // [DNS configuration]
    withDnsConfig(dnsConfig): { notifications+: { dnsConfig: dnsConfig } },
    // [DNS configuration]
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { notifications+: { dnsConfig+: dnsConfig } },
    // Alternative DNS policy for notifications controller Pods
    //
    // Default: `"ClusterFirst"`
    withDnsPolicy(dnsPolicy): { notifications+: { dnsPolicy: dnsPolicy } },
    // Enable notifications controller
    //
    // Default: `true`
    withEnabled(enabled): { notifications+: { enabled: enabled } },
    // Extra arguments to provide to the notifications controller (default: `""` (defaults to global.logging.level))
    withExtraArgs(extraArgs): { notifications+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Extra arguments to provide to the notifications controller (default: `""` (defaults to global.logging.level))
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { notifications+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional containers to be added to the notifications controller pod Note: Supports use of custom Helm templates
    withExtraContainers(extraContainers): { notifications+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Additional containers to be added to the notifications controller pod Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { notifications+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Additional container environment variables
    withExtraEnv(extraEnv): { notifications+: { extraEnv: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // envFrom to pass to the notifications controller (default: `[]` (See [values.yaml]))
    withExtraEnvFrom(extraEnvFrom): { notifications+: { extraEnvFrom: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // envFrom to pass to the notifications controller (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvFromMixin(extraEnvFrom): { notifications+: { extraEnvFrom+: if std.isArray(v=extraEnvFrom) then extraEnvFrom else [extraEnvFrom] } },
    // Additional container environment variables
    //
    // **Note:** This function appends passed data to existing values
    withExtraEnvMixin(extraEnv): { notifications+: { extraEnv+: if std.isArray(v=extraEnv) then extraEnv else [extraEnv] } },
    // List of extra mounts to add (normally used with extraVolumes)
    withExtraVolumeMounts(extraVolumeMounts): { notifications+: { extraVolumeMounts: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // List of extra mounts to add (normally used with extraVolumes)
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumeMountsMixin(extraVolumeMounts): { notifications+: { extraVolumeMounts+: if std.isArray(v=extraVolumeMounts) then extraVolumeMounts else [extraVolumeMounts] } },
    // List of extra volumes to add
    withExtraVolumes(extraVolumes): { notifications+: { extraVolumes: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    // List of extra volumes to add
    //
    // **Note:** This function appends passed data to existing values
    withExtraVolumesMixin(extraVolumes): { notifications+: { extraVolumes+: if std.isArray(v=extraVolumes) then extraVolumes else [extraVolumes] } },
    withImage(image): { notifications+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { notifications+: { image+: image } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    withImagePullSecrets(imagePullSecrets): { notifications+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { notifications+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Init containers to add to the notifications controller pod Note: Supports use of custom Helm templates
    withInitContainers(initContainers): { notifications+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Init containers to add to the notifications controller pod Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { notifications+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    withLivenessProbe(livenessProbe): { notifications+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { notifications+: { livenessProbe+: livenessProbe } },
    withMetrics(metrics): { notifications+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { notifications+: { metrics+: metrics } },
    // Notifications controller name string
    //
    // Default: `"notifications-controller"`
    withName(name): { notifications+: { name: name } },
    withNetworkPolicy(networkPolicy): { notifications+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { notifications+: { networkPolicy+: networkPolicy } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    withNodeSelector(nodeSelector): { notifications+: { nodeSelector: nodeSelector } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { notifications+: { nodeSelector+: nodeSelector } },
    // Configures notification services such as slack, email or custom webhook (default: See [values.yaml])
    withNotifiers(notifiers): { notifications+: { notifiers: notifiers } },
    // Configures notification services such as slack, email or custom webhook (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withNotifiersMixin(notifiers): { notifications+: { notifiers+: notifiers } },
    withPdb(pdb): { notifications+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { notifications+: { pdb+: pdb } },
    // Annotations to be applied to the notifications controller Pods
    withPodAnnotations(podAnnotations): { notifications+: { podAnnotations: podAnnotations } },
    // Annotations to be applied to the notifications controller Pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { notifications+: { podAnnotations+: podAnnotations } },
    // Labels to be applied to the notifications controller Pods
    withPodLabels(podLabels): { notifications+: { podLabels: podLabels } },
    // Labels to be applied to the notifications controller Pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { notifications+: { podLabels+: podLabels } },
    // Priority class for the notifications controller pods (default: `""` (defaults to global.priorityClassName))
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { notifications+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { notifications+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { notifications+: { readinessProbe+: readinessProbe } },
    // Resource limits and requests for the notifications controller
    withResources(resources): { notifications+: { resources: resources } },
    // Resource limits and requests for the notifications controller
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { notifications+: { resources+: resources } },
    // Runtime class name for the notifications controller (default: `""` (defaults to global.runtimeClassName))
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { notifications+: { runtimeClassName: runtimeClassName } },
    withSecret(secret): { notifications+: { secret: secret } },
    // **Note:** This function merges passed data with existing values
    withSecretMixin(secret): { notifications+: { secret+: secret } },
    withServiceAccount(serviceAccount): { notifications+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { notifications+: { serviceAccount+: serviceAccount } },
    withStartupProbe(startupProbe): { notifications+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { notifications+: { startupProbe+: startupProbe } },
    // Contains centrally managed global application subscriptions For more information: https://argo-cd.readthedocs.io/en/stable/operator-manual/notifications/subscriptions/
    withSubscriptions(subscriptions): { notifications+: { subscriptions: if std.isArray(v=subscriptions) then subscriptions else [subscriptions] } },
    // Contains centrally managed global application subscriptions For more information: https://argo-cd.readthedocs.io/en/stable/operator-manual/notifications/subscriptions/
    //
    // **Note:** This function appends passed data to existing values
    withSubscriptionsMixin(subscriptions): { notifications+: { subscriptions+: if std.isArray(v=subscriptions) then subscriptions else [subscriptions] } },
    // The notification template is used to generate the notification content For more information: https://argo-cd.readthedocs.io/en/stable/operator-manual/notifications/templates/
    withTemplates(templates): { notifications+: { templates: templates } },
    // The notification template is used to generate the notification content For more information: https://argo-cd.readthedocs.io/en/stable/operator-manual/notifications/templates/
    //
    // **Note:** This function merges passed data with existing values
    withTemplatesMixin(templates): { notifications+: { templates+: templates } },
    // terminationGracePeriodSeconds for container lifecycle hook
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { notifications+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    withTolerations(tolerations): { notifications+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { notifications+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Assign custom [TopologySpreadConstraints] rules to the application controller (default: `[]` (defaults to global.topologySpreadConstraints))
    withTopologySpreadConstraints(topologySpreadConstraints): { notifications+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Assign custom [TopologySpreadConstraints] rules to the application controller (default: `[]` (defaults to global.topologySpreadConstraints))
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { notifications+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // The trigger defines the condition when the notification should be sent For more information: https://argo-cd.readthedocs.io/en/stable/operator-manual/notifications/triggers/
    withTriggers(triggers): { notifications+: { triggers: triggers } },
    // The trigger defines the condition when the notification should be sent For more information: https://argo-cd.readthedocs.io/en/stable/operator-manual/notifications/triggers/
    //
    // **Note:** This function merges passed data with existing values
    withTriggersMixin(triggers): { notifications+: { triggers+: triggers } },
    withVpa(vpa): { notifications+: { vpa: vpa } },
    // **Note:** This function merges passed data with existing values
    withVpaMixin(vpa): { notifications+: { vpa+: vpa } },
  },
  openshift: {
    // enables using arbitrary uid for argo repo server
    //
    // Default: `false`
    withEnabled(enabled): { openshift+: { enabled: enabled } },
  },
  redis: {
    containerPorts: {
      // Metrics container port
      //
      // Default: `9121`
      withMetrics(metrics): { redis+: { containerPorts+: { metrics: metrics } } },
      // Redis container port
      //
      // Default: `6379`
      withRedis(redis): { redis+: { containerPorts+: { redis: redis } } },
    },
    // Redis container-level security context (default: See [values.yaml])
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { redis+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { redis+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { redis+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { redis+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { redis+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { redis+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { redis+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    exporter: {
      // Redis exporter security context (default: See [values.yaml])
      containerSecurityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapDrop(f): { redis+: { exporter+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          withDrop(drop): { redis+: { exporter+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { redis+: { exporter+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { redis+: { exporter+: { containerSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        // Default: `false`
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { redis+: { exporter+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { redis+: { exporter+: { containerSecurityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { redis+: { exporter+: { containerSecurityContext+: { capabilities+: capabilities } } } },
        // Default: `true`
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { redis+: { exporter+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // Default: `true`
        withRunAsNonRoot(runAsNonRoot): { redis+: { exporter+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } } },
        withSeccompProfile(seccompProfile): { redis+: { exporter+: { containerSecurityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { redis+: { exporter+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } } },
      },
      image: {
        // Image pull policy for the redis-exporter (default: `""` (defaults to global.image.imagePullPolicy))
        //
        // Default: `""`
        withImagePullPolicy(imagePullPolicy): { redis+: { exporter+: { image+: { imagePullPolicy: imagePullPolicy } } } },
        // Repository to use for the redis-exporter
        //
        // Default: `"ghcr.io/oliver006/redis_exporter"`
        withRepository(repository): { redis+: { exporter+: { image+: { repository: repository } } } },
        // Tag to use for the redis-exporter
        //
        // Default: `"v1.100.0"`
        withTag(tag): { redis+: { exporter+: { image+: { tag: tag } } } },
      },
      livenessProbe: {
        // Enable Kubernetes liveness probe for Redis exporter
        //
        // Default: `false`
        withEnabled(enabled): { redis+: { exporter+: { livenessProbe+: { enabled: enabled } } } },
        // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
        //
        // Default: `5`
        withFailureThreshold(failureThreshold): { redis+: { exporter+: { livenessProbe+: { failureThreshold: failureThreshold } } } },
        // Number of seconds after the container has started before [probe] is initiated
        //
        // Default: `30`
        withInitialDelaySeconds(initialDelaySeconds): { redis+: { exporter+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } } },
        // How often (in seconds) to perform the [probe]
        //
        // Default: `15`
        withPeriodSeconds(periodSeconds): { redis+: { exporter+: { livenessProbe+: { periodSeconds: periodSeconds } } } },
        // Minimum consecutive successes for the [probe] to be considered successful after having failed
        //
        // Default: `1`
        withSuccessThreshold(successThreshold): { redis+: { exporter+: { livenessProbe+: { successThreshold: successThreshold } } } },
        // Number of seconds after which the [probe] times out
        //
        // Default: `15`
        withTimeoutSeconds(timeoutSeconds): { redis+: { exporter+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } } },
      },
      // Transforms each element using the function f.
      mapEnv(f): { redis+: { exporter+: { env: std.map(f, super.env) } } },
      readinessProbe: {
        // Enable Kubernetes liveness probe for Redis exporter (optional)
        //
        // Default: `false`
        withEnabled(enabled): { redis+: { exporter+: { readinessProbe+: { enabled: enabled } } } },
        // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
        //
        // Default: `5`
        withFailureThreshold(failureThreshold): { redis+: { exporter+: { readinessProbe+: { failureThreshold: failureThreshold } } } },
        // Number of seconds after the container has started before [probe] is initiated
        //
        // Default: `30`
        withInitialDelaySeconds(initialDelaySeconds): { redis+: { exporter+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } } },
        // How often (in seconds) to perform the [probe]
        //
        // Default: `15`
        withPeriodSeconds(periodSeconds): { redis+: { exporter+: { readinessProbe+: { periodSeconds: periodSeconds } } } },
        // Minimum consecutive successes for the [probe] to be considered successful after having failed
        //
        // Default: `1`
        withSuccessThreshold(successThreshold): { redis+: { exporter+: { readinessProbe+: { successThreshold: successThreshold } } } },
        // Number of seconds after which the [probe] times out
        //
        // Default: `15`
        withTimeoutSeconds(timeoutSeconds): { redis+: { exporter+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } } },
      },
      // Redis exporter security context (default: See [values.yaml])
      withContainerSecurityContext(containerSecurityContext): { redis+: { exporter+: { containerSecurityContext: containerSecurityContext } } },
      // Redis exporter security context (default: See [values.yaml])
      //
      // **Note:** This function merges passed data with existing values
      withContainerSecurityContextMixin(containerSecurityContext): { redis+: { exporter+: { containerSecurityContext+: containerSecurityContext } } },
      // Enable Prometheus redis-exporter sidecar
      //
      // Default: `false`
      withEnabled(enabled): { redis+: { exporter+: { enabled: enabled } } },
      // Environment variables to pass to the Redis exporter
      withEnv(env): { redis+: { exporter+: { env: if std.isArray(v=env) then env else [env] } } },
      // Environment variables to pass to the Redis exporter
      //
      // **Note:** This function appends passed data to existing values
      withEnvMixin(env): { redis+: { exporter+: { env+: if std.isArray(v=env) then env else [env] } } },
      withImage(image): { redis+: { exporter+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { redis+: { exporter+: { image+: image } } },
      withLivenessProbe(livenessProbe): { redis+: { exporter+: { livenessProbe: livenessProbe } } },
      // **Note:** This function merges passed data with existing values
      withLivenessProbeMixin(livenessProbe): { redis+: { exporter+: { livenessProbe+: livenessProbe } } },
      withReadinessProbe(readinessProbe): { redis+: { exporter+: { readinessProbe: readinessProbe } } },
      // **Note:** This function merges passed data with existing values
      withReadinessProbeMixin(readinessProbe): { redis+: { exporter+: { readinessProbe+: readinessProbe } } },
      // Resource limits and requests for redis-exporter sidecar
      withResources(resources): { redis+: { exporter+: { resources: resources } } },
      // Resource limits and requests for redis-exporter sidecar
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { redis+: { exporter+: { resources+: resources } } },
    },
    image: {
      // Redis image pull policy (default: `""` (defaults to global.image.imagePullPolicy))
      //
      // Default: `""`
      withImagePullPolicy(imagePullPolicy): { redis+: { image+: { imagePullPolicy: imagePullPolicy } } },
      // Redis repository
      //
      // Default: `"ecr-public.aws.com/docker/library/redis"`
      withRepository(repository): { redis+: { image+: { repository: repository } } },
      // Redis tag Do not use 7.4.0 <= v < 8.0.0, otherwise you are no longer using an open source version of Redis
      //
      // Default: `"8.6.4-alpine"`
      withTag(tag): { redis+: { image+: { tag: tag } } },
    },
    livenessProbe: {
      // Enable Kubernetes liveness probe for Redis server
      //
      // Default: `false`
      withEnabled(enabled): { redis+: { livenessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { redis+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { redis+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `15`
      withPeriodSeconds(periodSeconds): { redis+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { redis+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `15`
      withTimeoutSeconds(timeoutSeconds): { redis+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { redis+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapEnvFrom(f): { redis+: { envFrom: std.map(f, super.envFrom) } },
    // Transforms each element using the function f.
    mapExtraArgs(f): { redis+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { redis+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { redis+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { redis+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { redis+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { redis+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { redis+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { redis+: { volumes: std.map(f, super.volumes) } },
    metrics: {
      service: {
        // Metrics service annotations
        withAnnotations(annotations): { redis+: { metrics+: { service+: { annotations: annotations } } } },
        // Metrics service annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { redis+: { metrics+: { service+: { annotations+: annotations } } } },
        // Metrics service clusterIP. `None` makes a "headless service" (no virtual IP)
        //
        // Default: `"None"`
        withClusterIP(clusterIP): { redis+: { metrics+: { service+: { clusterIP: clusterIP } } } },
        // Metrics service labels
        withLabels(labels): { redis+: { metrics+: { service+: { labels: labels } } } },
        // Metrics service labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { redis+: { metrics+: { service+: { labels+: labels } } } },
        // Metrics service port name
        //
        // Default: `"http-metrics"`
        withPortName(portName): { redis+: { metrics+: { service+: { portName: portName } } } },
        // Metrics service port
        //
        // Default: `9121`
        withServicePort(servicePort): { redis+: { metrics+: { service+: { servicePort: servicePort } } } },
        // Metrics service type
        //
        // Default: `"ClusterIP"`
        withType(type): { redis+: { metrics+: { service+: { type: type } } } },
      },
      serviceMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { redis+: { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { redis+: { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        // Prometheus ServiceMonitor labels
        withAdditionalLabels(additionalLabels): { redis+: { metrics+: { serviceMonitor+: { additionalLabels: additionalLabels } } } },
        // Prometheus ServiceMonitor labels
        //
        // **Note:** This function merges passed data with existing values
        withAdditionalLabelsMixin(additionalLabels): { redis+: { metrics+: { serviceMonitor+: { additionalLabels+: additionalLabels } } } },
        // Prometheus ServiceMonitor annotations
        withAnnotations(annotations): { redis+: { metrics+: { serviceMonitor+: { annotations: annotations } } } },
        // Prometheus ServiceMonitor annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { redis+: { metrics+: { serviceMonitor+: { annotations+: annotations } } } },
        // Enable a prometheus ServiceMonitor
        //
        // Default: `false`
        withEnabled(enabled): { redis+: { metrics+: { serviceMonitor+: { enabled: enabled } } } },
        // When true, honorLabels preserves the metric’s labels when they collide with the target’s labels.
        //
        // Default: `false`
        withHonorLabels(honorLabels): { redis+: { metrics+: { serviceMonitor+: { honorLabels: honorLabels } } } },
        // Interval at which metrics should be scraped
        //
        // Default: `"30s"`
        withInterval(interval): { redis+: { metrics+: { serviceMonitor+: { interval: interval } } } },
        // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
        withMetricRelabelings(metricRelabelings): { redis+: { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
        //
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { redis+: { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus ServiceMonitor namespace
        //
        // Default: `""`
        withNamespace(namespace): { redis+: { metrics+: { serviceMonitor+: { namespace: namespace } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        withRelabelings(relabelings): { redis+: { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        //
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { redis+: { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus ServiceMonitor scheme
        //
        // Default: `""`
        withScheme(scheme): { redis+: { metrics+: { serviceMonitor+: { scheme: scheme } } } },
        // Prometheus ServiceMonitor selector
        withSelector(selector): { redis+: { metrics+: { serviceMonitor+: { selector: selector } } } },
        // Prometheus ServiceMonitor selector
        //
        // **Note:** This function merges passed data with existing values
        withSelectorMixin(selector): { redis+: { metrics+: { serviceMonitor+: { selector+: selector } } } },
        // Prometheus ServiceMonitor tlsConfig
        withTlsConfig(tlsConfig): { redis+: { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } } },
        // Prometheus ServiceMonitor tlsConfig
        //
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { redis+: { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } } },
      },
      // Deploy metrics service
      //
      // Default: `false`
      withEnabled(enabled): { redis+: { metrics+: { enabled: enabled } } },
      withService(service): { redis+: { metrics+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { redis+: { metrics+: { service+: service } } },
      withServiceMonitor(serviceMonitor): { redis+: { metrics+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { redis+: { metrics+: { serviceMonitor+: serviceMonitor } } },
    },
    networkPolicy: {
      // Default network policy rules used by redis (default: `false` (defaults to global.networkPolicy.create))
      //
      // Default: `false`
      withCreate(create): { redis+: { networkPolicy+: { create: create } } },
    },
    pdb: {
      // Annotations to be added to Redis pdb
      withAnnotations(annotations): { redis+: { pdb+: { annotations: annotations } } },
      // Annotations to be added to Redis pdb
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { redis+: { pdb+: { annotations+: annotations } } },
      // Deploy a [PodDisruptionBudget] for the Redis
      //
      // Default: `false`
      withEnabled(enabled): { redis+: { pdb+: { enabled: enabled } } },
      // Labels to be added to Redis pdb
      withLabels(labels): { redis+: { pdb+: { labels: labels } } },
      // Labels to be added to Redis pdb
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { redis+: { pdb+: { labels+: labels } } },
      // Number of pods that are unavailable after eviction as number or percentage (eg.: 50%). Has higher precedence over `redis.pdb.minAvailable`
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { redis+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Number of pods that are available after eviction as number or percentage (eg.: 50%) (default: `""` (defaults to 0 if not specified))
      //
      // Default: `""`
      withMinAvailable(minAvailable): { redis+: { pdb+: { minAvailable: minAvailable } } },
      // Policy for evicting unhealthy (not ready) pods, either `IfHealthyBudget` or `AlwaysAllow` Defaults to `IfHealthyBudget` if not set
      //
      // Default: `""`
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { redis+: { pdb+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    readinessProbe: {
      // Enable Kubernetes liveness probe for Redis server
      //
      // Default: `false`
      withEnabled(enabled): { redis+: { readinessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `5`
      withFailureThreshold(failureThreshold): { redis+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `30`
      withInitialDelaySeconds(initialDelaySeconds): { redis+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `15`
      withPeriodSeconds(periodSeconds): { redis+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { redis+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `15`
      withTimeoutSeconds(timeoutSeconds): { redis+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Redis pod-level security context (default: See [values.yaml])
    securityContext: {
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { redis+: { securityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { redis+: { securityContext+: { runAsNonRoot: runAsNonRoot } } },
      // Default: `999`
      withRunAsUser(runAsUser): { redis+: { securityContext+: { runAsUser: runAsUser } } },
      withSeccompProfile(seccompProfile): { redis+: { securityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { redis+: { securityContext+: { seccompProfile+: seccompProfile } } },
    },
    service: {
      // Redis service annotations
      withAnnotations(annotations): { redis+: { service+: { annotations: annotations } } },
      // Redis service annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { redis+: { service+: { annotations+: annotations } } },
      // Additional redis service labels
      withLabels(labels): { redis+: { service+: { labels: labels } } },
      // Additional redis service labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { redis+: { service+: { labels+: labels } } },
    },
    serviceAccount: {
      // Annotations applied to created service account
      withAnnotations(annotations): { redis+: { serviceAccount+: { annotations: annotations } } },
      // Annotations applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { redis+: { serviceAccount+: { annotations+: annotations } } },
      // Automount API credentials for the Service Account
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { redis+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Create a service account for the redis pod
      //
      // Default: `false`
      withCreate(create): { redis+: { serviceAccount+: { create: create } } },
      // Service account name for redis pod
      //
      // Default: `""`
      withName(name): { redis+: { serviceAccount+: { name: name } } },
    },
    tls: {
      // Key of the CA certificate in that Secret, which the Argo CD components verify Redis with. Leave empty to verify Redis against the system CAs.
      //
      // Default: `"ca.crt"`
      withCaCertFile(caCertFile): { redis+: { tls+: { caCertFile: caCertFile } } },
      // Key of the server certificate in that Secret
      //
      // Default: `"tls.crt"`
      withCertFile(certFile): { redis+: { tls+: { certFile: certFile } } },
      // Serve Redis over TLS only, and connect the Argo CD server, repo server and application controller to it over TLS. Only applies to the single node Redis deployment.
      //
      // Default: `false`
      withEnabled(enabled): { redis+: { tls+: { enabled: enabled } } },
      // Key of the server private key in that Secret
      //
      // Default: `"tls.key"`
      withKeyFile(keyFile): { redis+: { tls+: { keyFile: keyFile } } },
      // Name of the Secret holding the Redis server certificate and key, such as one cert-manager creates. The certificate must name the Redis Service, which the Argo CD components connect to.
      //
      // Default: `""`
      withSecretName(secretName): { redis+: { tls+: { secretName: secretName } } },
    },
    vpa: {
      // Transforms each element using the function f.
      mapRecommenders(f): { redis+: { vpa+: { recommenders: std.map(f, super.recommenders) } } },
      // Annotations to be added to Redis vpa
      withAnnotations(annotations): { redis+: { vpa+: { annotations: annotations } } },
      // Annotations to be added to Redis vpa
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { redis+: { vpa+: { annotations+: annotations } } },
      // Controls how VPA computes the recommended resources for Redis container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      withContainerPolicy(containerPolicy): { redis+: { vpa+: { containerPolicy: containerPolicy } } },
      // Controls how VPA computes the recommended resources for Redis container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      //
      // **Note:** This function merges passed data with existing values
      withContainerPolicyMixin(containerPolicy): { redis+: { vpa+: { containerPolicy+: containerPolicy } } },
      // Deploy a [VerticalPodAutoscaler](https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically/) for the Redis
      //
      // Default: `false`
      withEnabled(enabled): { redis+: { vpa+: { enabled: enabled } } },
      // Labels to be added to Redis vpa
      withLabels(labels): { redis+: { vpa+: { labels: labels } } },
      // Labels to be added to Redis vpa
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { redis+: { vpa+: { labels+: labels } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      withRecommenders(recommenders): { redis+: { vpa+: { recommenders: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      //
      // **Note:** This function appends passed data to existing values
      withRecommendersMixin(recommenders): { redis+: { vpa+: { recommenders+: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      withStartupBoost(startupBoost): { redis+: { vpa+: { startupBoost: startupBoost } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      //
      // **Note:** This function merges passed data with existing values
      withStartupBoostMixin(startupBoost): { redis+: { vpa+: { startupBoost+: startupBoost } } },
      // One of the VPA operation modes Ref: https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically Note: Recreate update mode requires more than one replica unless the min-replicas VPA controller flag is overridden
      //
      // Default: `"Initial"`
      withUpdateMode(updateMode): { redis+: { vpa+: { updateMode: updateMode } } },
    },
    // Assign custom [affinity] rules to the deployment (default: `{}` (defaults to global.affinity preset))
    withAffinity(affinity): { redis+: { affinity: affinity } },
    // Assign custom [affinity] rules to the deployment (default: `{}` (defaults to global.affinity preset))
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { redis+: { affinity+: affinity } },
    // Automount API credentials for the Service Account into the pod.
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { redis+: { automountServiceAccountToken: automountServiceAccountToken } },
    withContainerPorts(containerPorts): { redis+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { redis+: { containerPorts+: containerPorts } },
    // Redis container-level security context (default: See [values.yaml])
    withContainerSecurityContext(containerSecurityContext): { redis+: { containerSecurityContext: containerSecurityContext } },
    // Redis container-level security context (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { redis+: { containerSecurityContext+: containerSecurityContext } },
    // Annotations to be added to the Redis server Deployment
    withDeploymentAnnotations(deploymentAnnotations): { redis+: { deploymentAnnotations: deploymentAnnotations } },
    // Annotations to be added to the Redis server Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { redis+: { deploymentAnnotations+: deploymentAnnotations } },
    // Labels for the Redis server Deployment
    withDeploymentLabels(deploymentLabels): { redis+: { deploymentLabels: deploymentLabels } },
    // Labels for the Redis server Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentLabelsMixin(deploymentLabels): { redis+: { deploymentLabels+: deploymentLabels } },
    // [DNS configuration]
    withDnsConfig(dnsConfig): { redis+: { dnsConfig: dnsConfig } },
    // [DNS configuration]
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { redis+: { dnsConfig+: dnsConfig } },
    // Alternative DNS policy for Redis server pods
    //
    // Default: `"ClusterFirst"`
    withDnsPolicy(dnsPolicy): { redis+: { dnsPolicy: dnsPolicy } },
    // Enable redis
    //
    // Default: `true`
    withEnabled(enabled): { redis+: { enabled: enabled } },
    // Environment variables to pass to the Redis server
    withEnv(env): { redis+: { env: if std.isArray(v=env) then env else [env] } },
    // envFrom to pass to the Redis server (default: `[]` (See [values.yaml]))
    withEnvFrom(envFrom): { redis+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // envFrom to pass to the Redis server (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withEnvFromMixin(envFrom): { redis+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Environment variables to pass to the Redis server
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { redis+: { env+: if std.isArray(v=env) then env else [env] } },
    // Existing Secret name for the embedded Redis password. The Secret must contain the key `auth`. Only used when `redisSecretInit.enabled` is `false`, otherwise the secret name is `argocd-redis`. Only applies to the single node Redis deployment. With `redis-ha.enabled` use `redis-ha.existingSecret` instead, and for external Redis use `externalRedis.existingSecret`.
    //
    // Default: `""`
    withExistingSecret(existingSecret): { redis+: { existingSecret: existingSecret } },
    withExporter(exporter): { redis+: { exporter: exporter } },
    // **Note:** This function merges passed data with existing values
    withExporterMixin(exporter): { redis+: { exporter+: exporter } },
    // Additional command line arguments to pass to redis-server
    withExtraArgs(extraArgs): { redis+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional command line arguments to pass to redis-server
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { redis+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional containers to be added to the redis pod Note: Supports use of custom Helm templates
    withExtraContainers(extraContainers): { redis+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Additional containers to be added to the redis pod Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { redis+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Host Network for redis pods
    //
    // Default: `false`
    withHostNetwork(hostNetwork): { redis+: { hostNetwork: hostNetwork } },
    withImage(image): { redis+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { redis+: { image+: image } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    withImagePullSecrets(imagePullSecrets): { redis+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { redis+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Init containers to add to the redis pod Note: Supports use of custom Helm templates
    withInitContainers(initContainers): { redis+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Init containers to add to the redis pod Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { redis+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    withLivenessProbe(livenessProbe): { redis+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { redis+: { livenessProbe+: livenessProbe } },
    withMetrics(metrics): { redis+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { redis+: { metrics+: metrics } },
    // Redis name
    //
    // Default: `"redis"`
    withName(name): { redis+: { name: name } },
    withNetworkPolicy(networkPolicy): { redis+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { redis+: { networkPolicy+: networkPolicy } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    withNodeSelector(nodeSelector): { redis+: { nodeSelector: nodeSelector } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { redis+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { redis+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { redis+: { pdb+: pdb } },
    // Annotations to be added to the Redis server pods
    withPodAnnotations(podAnnotations): { redis+: { podAnnotations: podAnnotations } },
    // Annotations to be added to the Redis server pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { redis+: { podAnnotations+: podAnnotations } },
    // Labels to be added to the Redis server pods
    withPodLabels(podLabels): { redis+: { podLabels: podLabels } },
    // Labels to be added to the Redis server pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { redis+: { podLabels+: podLabels } },
    // Priority class for redis pods (default: `""` (defaults to global.priorityClassName))
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { redis+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { redis+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { redis+: { readinessProbe+: readinessProbe } },
    // Resource limits and requests for redis
    withResources(resources): { redis+: { resources: resources } },
    // Resource limits and requests for redis
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { redis+: { resources+: resources } },
    // Runtime class name for redis (default: `""` (defaults to global.runtimeClassName))
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { redis+: { runtimeClassName: runtimeClassName } },
    // Redis pod-level security context (default: See [values.yaml])
    withSecurityContext(securityContext): { redis+: { securityContext: securityContext } },
    // Redis pod-level security context (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { redis+: { securityContext+: securityContext } },
    withService(service): { redis+: { service: service } },
    withServiceAccount(serviceAccount): { redis+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { redis+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { redis+: { service+: service } },
    // Redis service port
    //
    // Default: `6379`
    withServicePort(servicePort): { redis+: { servicePort: servicePort } },
    // terminationGracePeriodSeconds for container lifecycle hook
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { redis+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    withTls(tls): { redis+: { tls: tls } },
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { redis+: { tls+: tls } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    withTolerations(tolerations): { redis+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { redis+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Assign custom [TopologySpreadConstraints] rules to redis (default: `[]` (defaults to global.topologySpreadConstraints))
    withTopologySpreadConstraints(topologySpreadConstraints): { redis+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Assign custom [TopologySpreadConstraints] rules to redis (default: `[]` (defaults to global.topologySpreadConstraints))
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { redis+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Additional volumeMounts to the redis container
    withVolumeMounts(volumeMounts): { redis+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumeMounts to the redis container
    //
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { redis+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumes to the redis pod
    withVolumes(volumes): { redis+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Additional volumes to the redis pod
    //
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { redis+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
    withVpa(vpa): { redis+: { vpa: vpa } },
    // **Note:** This function merges passed data with existing values
    withVpaMixin(vpa): { redis+: { vpa+: vpa } },
  },
  redisHa: {
    // Redis HA statefulset container-level security context (default: See [values.yaml])
    containerSecurityContext: {
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { 'redis-ha'+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
    },
    exporter: {
      // Enable Prometheus redis-exporter sidecar
      //
      // Default: `false`
      withEnabled(enabled): { 'redis-ha'+: { exporter+: { enabled: enabled } } },
      // Repository to use for the redis-exporter
      //
      // Default: `"ghcr.io/oliver006/redis_exporter"`
      withImage(image): { 'redis-ha'+: { exporter+: { image: image } } },
      // Tag to use for the redis-exporter
      //
      // Default: `"v1.100.0"`
      withTag(tag): { 'redis-ha'+: { exporter+: { tag: tag } } },
    },
    haproxy: {
      // HAProxy container-level security context (default: See [values.yaml])
      containerSecurityContext: {
        // Default: `true`
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { 'redis-ha'+: { haproxy+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
      },
      image: {
        // HAProxy Image Repository
        //
        // Default: `"ecr-public.aws.com/docker/library/haproxy"`
        withRepository(repository): { 'redis-ha'+: { haproxy+: { image+: { repository: repository } } } },
      },
      // Custom labels for the haproxy pod. This is relevant for Argo CD CLI.
      labels: {
        // Default: `"argocd-redis-ha-haproxy"`
        withAppKubernetesIoName(appKubernetesIoName): { 'redis-ha'+: { haproxy+: { labels+: { 'app.kubernetes.io/name': appKubernetesIoName } } } },
      },
      // Transforms each element using the function f.
      mapTolerations(f): { 'redis-ha'+: { haproxy+: { tolerations: std.map(f, super.tolerations) } } },
      metrics: {
        // HAProxy enable prometheus metric scraping
        //
        // Default: `true`
        withEnabled(enabled): { 'redis-ha'+: { haproxy+: { metrics+: { enabled: enabled } } } },
      },
      // Additional affinities to add to the haproxy pods.
      withAdditionalAffinities(additionalAffinities): { 'redis-ha'+: { haproxy+: { additionalAffinities: additionalAffinities } } },
      // Additional affinities to add to the haproxy pods.
      //
      // **Note:** This function merges passed data with existing values
      withAdditionalAffinitiesMixin(additionalAffinities): { 'redis-ha'+: { haproxy+: { additionalAffinities+: additionalAffinities } } },
      // Assign custom [affinity] rules to the haproxy pods.
      //
      // Default: `""`
      withAffinity(affinity): { 'redis-ha'+: { haproxy+: { affinity: affinity } } },
      // HAProxy container-level security context (default: See [values.yaml])
      withContainerSecurityContext(containerSecurityContext): { 'redis-ha'+: { haproxy+: { containerSecurityContext: containerSecurityContext } } },
      // HAProxy container-level security context (default: See [values.yaml])
      //
      // **Note:** This function merges passed data with existing values
      withContainerSecurityContextMixin(containerSecurityContext): { 'redis-ha'+: { haproxy+: { containerSecurityContext+: containerSecurityContext } } },
      // Enabled HAProxy LoadBalancing/Proxy
      //
      // Default: `true`
      withEnabled(enabled): { 'redis-ha'+: { haproxy+: { enabled: enabled } } },
      // Whether the haproxy pods should be forced to run on separate nodes.
      //
      // Default: `true`
      withHardAntiAffinity(hardAntiAffinity): { 'redis-ha'+: { haproxy+: { hardAntiAffinity: hardAntiAffinity } } },
      withImage(image): { 'redis-ha'+: { haproxy+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { 'redis-ha'+: { haproxy+: { image+: image } } },
      // Custom labels for the haproxy pod. This is relevant for Argo CD CLI.
      withLabels(labels): { 'redis-ha'+: { haproxy+: { labels: labels } } },
      // Custom labels for the haproxy pod. This is relevant for Argo CD CLI.
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { 'redis-ha'+: { haproxy+: { labels+: labels } } },
      withMetrics(metrics): { 'redis-ha'+: { haproxy+: { metrics: metrics } } },
      // **Note:** This function merges passed data with existing values
      withMetricsMixin(metrics): { 'redis-ha'+: { haproxy+: { metrics+: metrics } } },
      // [Tolerations] for use with node taints for haproxy pods.
      withTolerations(tolerations): { 'redis-ha'+: { haproxy+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
      // [Tolerations] for use with node taints for haproxy pods.
      //
      // **Note:** This function appends passed data to existing values
      withTolerationsMixin(tolerations): { 'redis-ha'+: { haproxy+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } } },
    },
    image: {
      // Redis repository
      //
      // Default: `"ecr-public.aws.com/docker/library/redis"`
      withRepository(repository): { 'redis-ha'+: { image+: { repository: repository } } },
      // Redis tag Do not use 7.4.0 <= v < 8.0.0, otherwise you are no longer using an open source version of Redis Runs ahead of the upstream HA manifests' pin: the redis 8.2.x line is only built on Alpine 3.22, whose OpenSSL carries known vulnerabilities (GHSA-5p3w-hgjv-f6q3 report); 8.6.x is the patched base.
      //
      // Default: `"8.6.4-alpine"`
      withTag(tag): { 'redis-ha'+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapTolerations(f): { 'redis-ha'+: { tolerations: std.map(f, super.tolerations) } },
    persistentVolume: {
      // Configures persistence on Redis nodes
      //
      // Default: `false`
      withEnabled(enabled): { 'redis-ha'+: { persistentVolume+: { enabled: enabled } } },
    },
    redis: {
      // Any valid redis config options in this section will be applied to each server (see `redis-ha` chart) (default: See [values.yaml])
      config: {
        // Will save the DB if both the given number of seconds and the given number of write operations against the DB occurred. `""`  is disabled (default: `'""'`)
        //
        // Default: `"\"\""`
        withSave(save): { 'redis-ha'+: { redis+: { config+: { save: save } } } },
      },
      // Any valid redis config options in this section will be applied to each server (see `redis-ha` chart) (default: See [values.yaml])
      withConfig(config): { 'redis-ha'+: { redis+: { config: config } } },
      // Any valid redis config options in this section will be applied to each server (see `redis-ha` chart) (default: See [values.yaml])
      //
      // **Note:** This function merges passed data with existing values
      withConfigMixin(config): { 'redis-ha'+: { redis+: { config+: config } } },
      // Redis convention for naming the cluster group: must match `^[\\w-\\.]+$` and can be templated
      //
      // Default: `"argocd"`
      withMasterGroupName(masterGroupName): { 'redis-ha'+: { redis+: { masterGroupName: masterGroupName } } },
    },
    sentinel: {
      // Sentinel container lifecycle hooks. The default `postStart` hook resets the sentinel state after a rolling update to prevent high CPU usage (default: See [values.yaml])
      lifecycle: {
        postStart: {
          exec: {
            // Transforms each element using the function f.
            mapCommand(f): { 'redis-ha'+: { sentinel+: { lifecycle+: { postStart+: { exec+: { command: std.map(f, super.command) } } } } } },
            withCommand(command): { 'redis-ha'+: { sentinel+: { lifecycle+: { postStart+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } } } },
            // **Note:** This function appends passed data to existing values
            withCommandMixin(command): { 'redis-ha'+: { sentinel+: { lifecycle+: { postStart+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } } } },
          },
          withExec(exec): { 'redis-ha'+: { sentinel+: { lifecycle+: { postStart+: { exec: exec } } } } },
          // **Note:** This function merges passed data with existing values
          withExecMixin(exec): { 'redis-ha'+: { sentinel+: { lifecycle+: { postStart+: { exec+: exec } } } } },
        },
        withPostStart(postStart): { 'redis-ha'+: { sentinel+: { lifecycle+: { postStart: postStart } } } },
        // **Note:** This function merges passed data with existing values
        withPostStartMixin(postStart): { 'redis-ha'+: { sentinel+: { lifecycle+: { postStart+: postStart } } } },
      },
      // Sentinel container lifecycle hooks. The default `postStart` hook resets the sentinel state after a rolling update to prevent high CPU usage (default: See [values.yaml])
      withLifecycle(lifecycle): { 'redis-ha'+: { sentinel+: { lifecycle: lifecycle } } },
      // Sentinel container lifecycle hooks. The default `postStart` hook resets the sentinel state after a rolling update to prevent high CPU usage (default: See [values.yaml])
      //
      // **Note:** This function merges passed data with existing values
      withLifecycleMixin(lifecycle): { 'redis-ha'+: { sentinel+: { lifecycle+: lifecycle } } },
    },
    // Assign custom [TopologySpreadConstraints] rules to the Redis pods. https://kubernetes.io/docs/concepts/scheduling-eviction/topology-spread-constraints/
    topologySpreadConstraints: {
      // Enable Redis HA topology spread constraints
      //
      // Default: `false`
      withEnabled(enabled): { 'redis-ha'+: { topologySpreadConstraints+: { enabled: enabled } } },
      // Max skew of pods tolerated (default: `""` (defaults to `1`))
      //
      // Default: `""`
      withMaxSkew(maxSkew): { 'redis-ha'+: { topologySpreadConstraints+: { maxSkew: maxSkew } } },
      // Topology key for spread (default: `""` (defaults to `topology.kubernetes.io/zone`))
      //
      // Default: `""`
      withTopologyKey(topologyKey): { 'redis-ha'+: { topologySpreadConstraints+: { topologyKey: topologyKey } } },
      // Enforcement policy, hard or soft (default: `""` (defaults to `ScheduleAnyway`))
      //
      // Default: `""`
      withWhenUnsatisfiable(whenUnsatisfiable): { 'redis-ha'+: { topologySpreadConstraints+: { whenUnsatisfiable: whenUnsatisfiable } } },
    },
    // Additional affinities to add to the Redis server pods.
    withAdditionalAffinities(additionalAffinities): { 'redis-ha'+: { additionalAffinities: additionalAffinities } },
    // Additional affinities to add to the Redis server pods.
    //
    // **Note:** This function merges passed data with existing values
    withAdditionalAffinitiesMixin(additionalAffinities): { 'redis-ha'+: { additionalAffinities+: additionalAffinities } },
    // Assign custom [affinity] rules to the Redis pods.
    //
    // Default: `""`
    withAffinity(affinity): { 'redis-ha'+: { affinity: affinity } },
    // Configures redis-ha with AUTH
    //
    // Default: `true`
    withAuth(auth): { 'redis-ha'+: { auth: auth } },
    // Redis HA statefulset container-level security context (default: See [values.yaml])
    withContainerSecurityContext(containerSecurityContext): { 'redis-ha'+: { containerSecurityContext: containerSecurityContext } },
    // Redis HA statefulset container-level security context (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { 'redis-ha'+: { containerSecurityContext+: containerSecurityContext } },
    // Enables the Redis HA subchart and disables the custom Redis single node deployment
    //
    // Default: `false`
    withEnabled(enabled): { 'redis-ha'+: { enabled: enabled } },
    // Existing Secret to use for redis-ha authentication. By default the redis-secret-init Job is generating this Secret. When `redisSecretInit.enabled` is `false`, the Argo CD components read the Redis password from this Secret too (key `redis-ha.authKey`).
    //
    // Default: `"argocd-redis"`
    withExistingSecret(existingSecret): { 'redis-ha'+: { existingSecret: existingSecret } },
    withExporter(exporter): { 'redis-ha'+: { exporter: exporter } },
    // **Note:** This function merges passed data with existing values
    withExporterMixin(exporter): { 'redis-ha'+: { exporter+: exporter } },
    withHaproxy(haproxy): { 'redis-ha'+: { haproxy: haproxy } },
    // **Note:** This function merges passed data with existing values
    withHaproxyMixin(haproxy): { 'redis-ha'+: { haproxy+: haproxy } },
    // Whether the Redis server pods should be forced to run on separate nodes.
    //
    // Default: `true`
    withHardAntiAffinity(hardAntiAffinity): { 'redis-ha'+: { hardAntiAffinity: hardAntiAffinity } },
    withImage(image): { 'redis-ha'+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { 'redis-ha'+: { image+: image } },
    withPersistentVolume(persistentVolume): { 'redis-ha'+: { persistentVolume: persistentVolume } },
    // **Note:** This function merges passed data with existing values
    withPersistentVolumeMixin(persistentVolume): { 'redis-ha'+: { persistentVolume+: persistentVolume } },
    withRedis(redis): { 'redis-ha'+: { redis: redis } },
    // **Note:** This function merges passed data with existing values
    withRedisMixin(redis): { 'redis-ha'+: { redis+: redis } },
    withSentinel(sentinel): { 'redis-ha'+: { sentinel: sentinel } },
    // **Note:** This function merges passed data with existing values
    withSentinelMixin(sentinel): { 'redis-ha'+: { sentinel+: sentinel } },
    // [Tolerations] for use with node taints for Redis pods.
    withTolerations(tolerations): { 'redis-ha'+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // [Tolerations] for use with node taints for Redis pods.
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { 'redis-ha'+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Assign custom [TopologySpreadConstraints] rules to the Redis pods. https://kubernetes.io/docs/concepts/scheduling-eviction/topology-spread-constraints/
    withTopologySpreadConstraints(topologySpreadConstraints): { 'redis-ha'+: { topologySpreadConstraints: topologySpreadConstraints } },
    // Assign custom [TopologySpreadConstraints] rules to the Redis pods. https://kubernetes.io/docs/concepts/scheduling-eviction/topology-spread-constraints/
    //
    // **Note:** This function merges passed data with existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { 'redis-ha'+: { topologySpreadConstraints+: topologySpreadConstraints } },
  },
  redisSecretInit: {
    // Application controller container-level security context (default: See [values.yaml])
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { redisSecretInit+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { redisSecretInit+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { redisSecretInit+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { redisSecretInit+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { redisSecretInit+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { redisSecretInit+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { redisSecretInit+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { redisSecretInit+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { redisSecretInit+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      withSeccompProfile(seccompProfile): { redisSecretInit+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { redisSecretInit+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    image: {
      // Image pull policy for the Redis secret-init Job (default: `""` (defaults to global.image.imagePullPolicy))
      //
      // Default: `""`
      withImagePullPolicy(imagePullPolicy): { redisSecretInit+: { image+: { imagePullPolicy: imagePullPolicy } } },
      // Repository to use for the Redis secret-init Job (default: `""` (defaults to global.image.repository))
      //
      // Default: `""`
      withRepository(repository): { redisSecretInit+: { image+: { repository: repository } } },
      // Tag to use for the Redis secret-init Job (default: `""` (defaults to global.image.tag))
      //
      // Default: `""`
      withTag(tag): { redisSecretInit+: { image+: { tag: tag } } },
    },
    // Transforms each element using the function f.
    mapExtraArgs(f): { redisSecretInit+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { redisSecretInit+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapTolerations(f): { redisSecretInit+: { tolerations: std.map(f, super.tolerations) } },
    // Redis secret-init Job pod-level security context (default: See [values.yaml])
    securityContext: {
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { redisSecretInit+: { securityContext+: { seccompProfile+: { type: type } } } },
      },
      withSeccompProfile(seccompProfile): { redisSecretInit+: { securityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { redisSecretInit+: { securityContext+: { seccompProfile+: seccompProfile } } },
    },
    serviceAccount: {
      // Annotations applied to created service account
      withAnnotations(annotations): { redisSecretInit+: { serviceAccount+: { annotations: annotations } } },
      // Annotations applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { redisSecretInit+: { serviceAccount+: { annotations+: annotations } } },
      // Automount API credentials for the Service Account
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { redisSecretInit+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Create a service account for the redis pod
      //
      // Default: `true`
      withCreate(create): { redisSecretInit+: { serviceAccount+: { create: create } } },
      // Service account name for redis pod
      //
      // Default: `""`
      withName(name): { redisSecretInit+: { serviceAccount+: { name: name } } },
    },
    // (int) Maximum lifetime of the secret initialization Job in seconds
    withActiveDeadlineSeconds(activeDeadlineSeconds): { redisSecretInit+: { activeDeadlineSeconds: activeDeadlineSeconds } },
    // Assign custom [affinity] rules to the Redis secret-init Job
    withAffinity(affinity): { redisSecretInit+: { affinity: affinity } },
    // Assign custom [affinity] rules to the Redis secret-init Job
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { redisSecretInit+: { affinity+: affinity } },
    // (bool) Override the ServiceAccount token mount policy on the secret initialization Pod
    withAutomountServiceAccountToken(automountServiceAccountToken): { redisSecretInit+: { automountServiceAccountToken: automountServiceAccountToken } },
    // (int) Maximum retries for the secret initialization Job
    withBackoffLimit(backoffLimit): { redisSecretInit+: { backoffLimit: backoffLimit } },
    // Application controller container-level security context (default: See [values.yaml])
    withContainerSecurityContext(containerSecurityContext): { redisSecretInit+: { containerSecurityContext: containerSecurityContext } },
    // Application controller container-level security context (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { redisSecretInit+: { containerSecurityContext+: containerSecurityContext } },
    // [DNS configuration]
    withDnsConfig(dnsConfig): { redisSecretInit+: { dnsConfig: dnsConfig } },
    // [DNS configuration]
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { redisSecretInit+: { dnsConfig+: dnsConfig } },
    // Alternative DNS policy for Redis secret-init Job
    //
    // Default: `"ClusterFirst"`
    withDnsPolicy(dnsPolicy): { redisSecretInit+: { dnsPolicy: dnsPolicy } },
    // Enable Redis secret initialization. If disabled, secret must be provisioned by alternative methods
    //
    // Default: `true`
    withEnabled(enabled): { redisSecretInit+: { enabled: enabled } },
    // Additional command line arguments for the Redis secret-init Job
    withExtraArgs(extraArgs): { redisSecretInit+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional command line arguments for the Redis secret-init Job
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { redisSecretInit+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Host Network for redis-secret-init pods
    //
    // Default: `false`
    withHostNetwork(hostNetwork): { redisSecretInit+: { hostNetwork: hostNetwork } },
    withImage(image): { redisSecretInit+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { redisSecretInit+: { image+: image } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    withImagePullSecrets(imagePullSecrets): { redisSecretInit+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { redisSecretInit+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Annotations to be added to the Redis secret-init Job
    withJobAnnotations(jobAnnotations): { redisSecretInit+: { jobAnnotations: jobAnnotations } },
    // Annotations to be added to the Redis secret-init Job
    //
    // **Note:** This function merges passed data with existing values
    withJobAnnotationsMixin(jobAnnotations): { redisSecretInit+: { jobAnnotations+: jobAnnotations } },
    // Redis secret-init name
    //
    // Default: `"redis-secret-init"`
    withName(name): { redisSecretInit+: { name: name } },
    // Node selector to be added to the Redis secret-init Job (default: `{}` (defaults to global.nodeSelector))
    withNodeSelector(nodeSelector): { redisSecretInit+: { nodeSelector: nodeSelector } },
    // Node selector to be added to the Redis secret-init Job (default: `{}` (defaults to global.nodeSelector))
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { redisSecretInit+: { nodeSelector+: nodeSelector } },
    // Annotations to be added to the Redis secret-init Job
    withPodAnnotations(podAnnotations): { redisSecretInit+: { podAnnotations: podAnnotations } },
    // Annotations to be added to the Redis secret-init Job
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { redisSecretInit+: { podAnnotations+: podAnnotations } },
    // Labels to be added to the Redis secret-init Job
    withPodLabels(podLabels): { redisSecretInit+: { podLabels: podLabels } },
    // Labels to be added to the Redis secret-init Job
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { redisSecretInit+: { podLabels+: podLabels } },
    // Priority class for Redis secret-init Job (default: `""` (defaults to global.priorityClassName))
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { redisSecretInit+: { priorityClassName: priorityClassName } },
    // Resource limits and requests for Redis secret-init Job
    withResources(resources): { redisSecretInit+: { resources: resources } },
    // Resource limits and requests for Redis secret-init Job
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { redisSecretInit+: { resources+: resources } },
    // Runtime class name for the Redis secret-init Job (default: `""` (defaults to global.runtimeClassName))
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { redisSecretInit+: { runtimeClassName: runtimeClassName } },
    // Redis secret-init Job pod-level security context (default: See [values.yaml])
    withSecurityContext(securityContext): { redisSecretInit+: { securityContext: securityContext } },
    // Redis secret-init Job pod-level security context (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withSecurityContextMixin(securityContext): { redisSecretInit+: { securityContext+: securityContext } },
    withServiceAccount(serviceAccount): { redisSecretInit+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { redisSecretInit+: { serviceAccount+: serviceAccount } },
    // Tolerations to be added to the Redis secret-init Job (default: `[]` (defaults to global.tolerations))
    withTolerations(tolerations): { redisSecretInit+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Tolerations to be added to the Redis secret-init Job (default: `[]` (defaults to global.tolerations))
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { redisSecretInit+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
  },
  repoServer: {
    autoscaling: {
      // Transforms each element using the function f.
      mapMetrics(f): { repoServer+: { autoscaling+: { metrics: std.map(f, super.metrics) } } },
      // Configures the scaling behavior of the target in both Up and Down directions.
      withBehavior(behavior): { repoServer+: { autoscaling+: { behavior: behavior } } },
      // Configures the scaling behavior of the target in both Up and Down directions.
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { repoServer+: { autoscaling+: { behavior+: behavior } } },
      // Enable Horizontal Pod Autoscaler ([HPA]) for the repo server
      //
      // Default: `false`
      withEnabled(enabled): { repoServer+: { autoscaling+: { enabled: enabled } } },
      // Maximum number of replicas for the repo server [HPA]
      //
      // Default: `5`
      withMaxReplicas(maxReplicas): { repoServer+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Configures custom HPA metrics for the Argo CD repo server Ref: https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/
      withMetrics(metrics): { repoServer+: { autoscaling+: { metrics: if std.isArray(v=metrics) then metrics else [metrics] } } },
      // Configures custom HPA metrics for the Argo CD repo server Ref: https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/
      //
      // **Note:** This function appends passed data to existing values
      withMetricsMixin(metrics): { repoServer+: { autoscaling+: { metrics+: if std.isArray(v=metrics) then metrics else [metrics] } } },
      // Minimum number of replicas for the repo server [HPA]
      //
      // Default: `1`
      withMinReplicas(minReplicas): { repoServer+: { autoscaling+: { minReplicas: minReplicas } } },
      // Average CPU utilization percentage for the repo server [HPA]
      //
      // Default: `50`
      withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { repoServer+: { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } } },
      // Average memory utilization percentage for the repo server [HPA]
      //
      // Default: `50`
      withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { repoServer+: { autoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } } },
    },
    certificateSecret: {
      // Annotations to be added to argocd-repo-server-tls secret
      withAnnotations(annotations): { repoServer+: { certificateSecret+: { annotations: annotations } } },
      // Annotations to be added to argocd-repo-server-tls secret
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { repoServer+: { certificateSecret+: { annotations+: annotations } } },
      // Certificate authority. Required for self-signed certificates.
      //
      // Default: `""`
      withCa(ca): { repoServer+: { certificateSecret+: { ca: ca } } },
      // Certificate data. Must contain SANs of Repo service (ie: argocd-repo-server, argocd-repo-server.argo-cd.svc)
      //
      // Default: `""`
      withCrt(crt): { repoServer+: { certificateSecret+: { crt: crt } } },
      // Create argocd-repo-server-tls secret
      //
      // Default: `false`
      withEnabled(enabled): { repoServer+: { certificateSecret+: { enabled: enabled } } },
      // Certificate private key
      //
      // Default: `""`
      withKey(key): { repoServer+: { certificateSecret+: { key: key } } },
      // Labels to be added to argocd-repo-server-tls secret
      withLabels(labels): { repoServer+: { certificateSecret+: { labels: labels } } },
      // Labels to be added to argocd-repo-server-tls secret
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { repoServer+: { certificateSecret+: { labels+: labels } } },
    },
    clusterRoleRules: {
      // Transforms each element using the function f.
      mapRules(f): { repoServer+: { clusterRoleRules+: { rules: std.map(f, super.rules) } } },
      // Enable custom rules for the Repo server's Cluster Role resource
      //
      // Default: `false`
      withEnabled(enabled): { repoServer+: { clusterRoleRules+: { enabled: enabled } } },
      // List of custom rules for the Repo server's Cluster Role resource
      withRules(rules): { repoServer+: { clusterRoleRules+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // List of custom rules for the Repo server's Cluster Role resource
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { repoServer+: { clusterRoleRules+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    containerPorts: {
      // Metrics container port
      //
      // Default: `8084`
      withMetrics(metrics): { repoServer+: { containerPorts+: { metrics: metrics } } },
      // Repo server container port
      //
      // Default: `8081`
      withServer(server): { repoServer+: { containerPorts+: { server: server } } },
    },
    // Repo server container-level security context (default: See [values.yaml])
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { repoServer+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { repoServer+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { repoServer+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { repoServer+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { repoServer+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { repoServer+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { repoServer+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { repoServer+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { repoServer+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      withSeccompProfile(seccompProfile): { repoServer+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { repoServer+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    copyutil: {
      // Extra arguments for the cp command in the repo server copyutil initContainer (default: `"--update=none"`)
      //
      // Default: `"--update=none"`
      withExtraArgs(extraArgs): { repoServer+: { copyutil+: { extraArgs: extraArgs } } },
      // Resource limits and requests for the repo server copyutil initContainer
      withResources(resources): { repoServer+: { copyutil+: { resources: resources } } },
      // Resource limits and requests for the repo server copyutil initContainer
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { repoServer+: { copyutil+: { resources+: resources } } },
    },
    emptyDir: {
      // EmptyDir size limit for repo server (default: `""` (defaults not set if not specified i.e. no size limit))
      //
      // Default: `""`
      withSizeLimit(sizeLimit): { repoServer+: { emptyDir+: { sizeLimit: sizeLimit } } },
    },
    image: {
      // Image pull policy for the repo server (default: `""` (defaults to global.image.imagePullPolicy))
      //
      // Default: `""`
      withImagePullPolicy(imagePullPolicy): { repoServer+: { image+: { imagePullPolicy: imagePullPolicy } } },
      // Repository to use for the repo server (default: `""` (defaults to global.image.repository))
      //
      // Default: `""`
      withRepository(repository): { repoServer+: { image+: { repository: repository } } },
      // Tag to use for the repo server (default: `""` (defaults to global.image.tag))
      //
      // Default: `""`
      withTag(tag): { repoServer+: { image+: { tag: tag } } },
    },
    livenessProbe: {
      // Enable Kubernetes liveness probe for Repo Server
      //
      // Default: `true`
      withEnabled(enabled): { repoServer+: { livenessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { repoServer+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Http path to use for the liveness probe
      //
      // Default: `"/healthz?full=true"`
      withHttpPath(httpPath): { repoServer+: { livenessProbe+: { httpPath: httpPath } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { repoServer+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { repoServer+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { repoServer+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { repoServer+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { repoServer+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapEnvFrom(f): { repoServer+: { envFrom: std.map(f, super.envFrom) } },
    // Transforms each element using the function f.
    mapExtraArgs(f): { repoServer+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { repoServer+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { repoServer+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { repoServer+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapRbac(f): { repoServer+: { rbac: std.map(f, super.rbac) } },
    // Transforms each element using the function f.
    mapTolerations(f): { repoServer+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { repoServer+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { repoServer+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { repoServer+: { volumes: std.map(f, super.volumes) } },
    metrics: {
      service: {
        // Metrics service annotations
        withAnnotations(annotations): { repoServer+: { metrics+: { service+: { annotations: annotations } } } },
        // Metrics service annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { repoServer+: { metrics+: { service+: { annotations+: annotations } } } },
        // Metrics service clusterIP. `None` makes a "headless service" (no virtual IP)
        //
        // Default: `""`
        withClusterIP(clusterIP): { repoServer+: { metrics+: { service+: { clusterIP: clusterIP } } } },
        // Metrics service labels
        withLabels(labels): { repoServer+: { metrics+: { service+: { labels: labels } } } },
        // Metrics service labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { repoServer+: { metrics+: { service+: { labels+: labels } } } },
        // Metrics service port name
        //
        // Default: `"http-metrics"`
        withPortName(portName): { repoServer+: { metrics+: { service+: { portName: portName } } } },
        // Metrics service port
        //
        // Default: `8084`
        withServicePort(servicePort): { repoServer+: { metrics+: { service+: { servicePort: servicePort } } } },
        // Metrics service type
        //
        // Default: `"ClusterIP"`
        withType(type): { repoServer+: { metrics+: { service+: { type: type } } } },
      },
      serviceMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { repoServer+: { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { repoServer+: { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        // Prometheus ServiceMonitor labels
        withAdditionalLabels(additionalLabels): { repoServer+: { metrics+: { serviceMonitor+: { additionalLabels: additionalLabels } } } },
        // Prometheus ServiceMonitor labels
        //
        // **Note:** This function merges passed data with existing values
        withAdditionalLabelsMixin(additionalLabels): { repoServer+: { metrics+: { serviceMonitor+: { additionalLabels+: additionalLabels } } } },
        // Prometheus ServiceMonitor annotations
        withAnnotations(annotations): { repoServer+: { metrics+: { serviceMonitor+: { annotations: annotations } } } },
        // Prometheus ServiceMonitor annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { repoServer+: { metrics+: { serviceMonitor+: { annotations+: annotations } } } },
        // Enable a prometheus ServiceMonitor
        //
        // Default: `false`
        withEnabled(enabled): { repoServer+: { metrics+: { serviceMonitor+: { enabled: enabled } } } },
        // When true, honorLabels preserves the metric’s labels when they collide with the target’s labels.
        //
        // Default: `false`
        withHonorLabels(honorLabels): { repoServer+: { metrics+: { serviceMonitor+: { honorLabels: honorLabels } } } },
        // Prometheus ServiceMonitor interval
        //
        // Default: `"30s"`
        withInterval(interval): { repoServer+: { metrics+: { serviceMonitor+: { interval: interval } } } },
        // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
        withMetricRelabelings(metricRelabelings): { repoServer+: { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
        //
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { repoServer+: { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus ServiceMonitor namespace
        //
        // Default: `""`
        withNamespace(namespace): { repoServer+: { metrics+: { serviceMonitor+: { namespace: namespace } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        withRelabelings(relabelings): { repoServer+: { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        //
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { repoServer+: { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus ServiceMonitor scheme
        //
        // Default: `""`
        withScheme(scheme): { repoServer+: { metrics+: { serviceMonitor+: { scheme: scheme } } } },
        // Prometheus ServiceMonitor scrapeTimeout. If empty, Prometheus uses the global scrape timeout unless it is less than the target's scrape interval value in which the latter is used.
        //
        // Default: `""`
        withScrapeTimeout(scrapeTimeout): { repoServer+: { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } } },
        // Prometheus ServiceMonitor selector
        withSelector(selector): { repoServer+: { metrics+: { serviceMonitor+: { selector: selector } } } },
        // Prometheus ServiceMonitor selector
        //
        // **Note:** This function merges passed data with existing values
        withSelectorMixin(selector): { repoServer+: { metrics+: { serviceMonitor+: { selector+: selector } } } },
        // Prometheus ServiceMonitor tlsConfig
        withTlsConfig(tlsConfig): { repoServer+: { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } } },
        // Prometheus ServiceMonitor tlsConfig
        //
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { repoServer+: { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } } },
      },
      // Deploy metrics service
      //
      // Default: `false`
      withEnabled(enabled): { repoServer+: { metrics+: { enabled: enabled } } },
      withService(service): { repoServer+: { metrics+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { repoServer+: { metrics+: { service+: service } } },
      withServiceMonitor(serviceMonitor): { repoServer+: { metrics+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { repoServer+: { metrics+: { serviceMonitor+: serviceMonitor } } },
    },
    networkPolicy: {
      // Default network policy rules used by repo server (default: `false` (defaults to global.networkPolicy.create))
      //
      // Default: `false`
      withCreate(create): { repoServer+: { networkPolicy+: { create: create } } },
    },
    pdb: {
      // Annotations to be added to repo server pdb
      withAnnotations(annotations): { repoServer+: { pdb+: { annotations: annotations } } },
      // Annotations to be added to repo server pdb
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { repoServer+: { pdb+: { annotations+: annotations } } },
      // Deploy a [PodDisruptionBudget] for the repo server
      //
      // Default: `false`
      withEnabled(enabled): { repoServer+: { pdb+: { enabled: enabled } } },
      // Labels to be added to repo server pdb
      withLabels(labels): { repoServer+: { pdb+: { labels: labels } } },
      // Labels to be added to repo server pdb
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { repoServer+: { pdb+: { labels+: labels } } },
      // Number of pods that are unavailable after eviction as number or percentage (eg.: 50%). Has higher precedence over `repoServer.pdb.minAvailable`
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { repoServer+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Number of pods that are available after eviction as number or percentage (eg.: 50%) (default: `""` (defaults to 0 if not specified))
      //
      // Default: `""`
      withMinAvailable(minAvailable): { repoServer+: { pdb+: { minAvailable: minAvailable } } },
      // Policy for evicting unhealthy (not ready) pods, either `IfHealthyBudget` or `AlwaysAllow` Defaults to `IfHealthyBudget` if not set
      //
      // Default: `""`
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { repoServer+: { pdb+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    readinessProbe: {
      // Enable Kubernetes readiness probe for Repo Server
      //
      // Default: `true`
      withEnabled(enabled): { repoServer+: { readinessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { repoServer+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Http path to use for the readiness probe
      //
      // Default: `"/healthz"`
      withHttpPath(httpPath): { repoServer+: { readinessProbe+: { httpPath: httpPath } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { repoServer+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { repoServer+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { repoServer+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { repoServer+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    service: {
      // Repo server service annotations
      withAnnotations(annotations): { repoServer+: { service+: { annotations: annotations } } },
      // Repo server service annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { repoServer+: { service+: { annotations+: annotations } } },
      // Repo server service labels
      withLabels(labels): { repoServer+: { service+: { labels: labels } } },
      // Repo server service labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { repoServer+: { service+: { labels+: labels } } },
      // Repo server service port
      //
      // Default: `8081`
      withPort(port): { repoServer+: { service+: { port: port } } },
      // Repo server service port name
      //
      // Default: `"tcp-repo-server"`
      withPortName(portName): { repoServer+: { service+: { portName: portName } } },
      // Traffic distribution preference for the repo server service. If the field is not set, the implementation will apply its default routing strategy.
      //
      // Default: `""`
      withTrafficDistribution(trafficDistribution): { repoServer+: { service+: { trafficDistribution: trafficDistribution } } },
    },
    serviceAccount: {
      // Annotations applied to created service account
      withAnnotations(annotations): { repoServer+: { serviceAccount+: { annotations: annotations } } },
      // Annotations applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { repoServer+: { serviceAccount+: { annotations+: annotations } } },
      // Automount API credentials for the Service Account
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { repoServer+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Create repo server service account
      //
      // Default: `true`
      withCreate(create): { repoServer+: { serviceAccount+: { create: create } } },
      // Labels applied to created service account
      withLabels(labels): { repoServer+: { serviceAccount+: { labels: labels } } },
      // Labels applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { repoServer+: { serviceAccount+: { labels+: labels } } },
      // Repo server service account name
      //
      // Default: `""`
      withName(name): { repoServer+: { serviceAccount+: { name: name } } },
    },
    startupProbe: {
      // Enable Kubernetes startup probe for Repo Server
      //
      // Default: `false`
      withEnabled(enabled): { repoServer+: { startupProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `20`
      withFailureThreshold(failureThreshold): { repoServer+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Http path to use for the startup probe
      //
      // Default: `"/healthz"`
      withHttpPath(httpPath): { repoServer+: { startupProbe+: { httpPath: httpPath } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { repoServer+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { repoServer+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { repoServer+: { startupProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { repoServer+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    vpa: {
      // Transforms each element using the function f.
      mapRecommenders(f): { repoServer+: { vpa+: { recommenders: std.map(f, super.recommenders) } } },
      // Annotations to be added to repo server vpa
      withAnnotations(annotations): { repoServer+: { vpa+: { annotations: annotations } } },
      // Annotations to be added to repo server vpa
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { repoServer+: { vpa+: { annotations+: annotations } } },
      // Controls how VPA computes the recommended resources for repo server container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      withContainerPolicy(containerPolicy): { repoServer+: { vpa+: { containerPolicy: containerPolicy } } },
      // Controls how VPA computes the recommended resources for repo server container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      //
      // **Note:** This function merges passed data with existing values
      withContainerPolicyMixin(containerPolicy): { repoServer+: { vpa+: { containerPolicy+: containerPolicy } } },
      // Deploy a [VerticalPodAutoscaler](https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically/) for the repo server
      //
      // Default: `false`
      withEnabled(enabled): { repoServer+: { vpa+: { enabled: enabled } } },
      // Labels to be added to repo server vpa
      withLabels(labels): { repoServer+: { vpa+: { labels: labels } } },
      // Labels to be added to repo server vpa
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { repoServer+: { vpa+: { labels+: labels } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      withRecommenders(recommenders): { repoServer+: { vpa+: { recommenders: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      //
      // **Note:** This function appends passed data to existing values
      withRecommendersMixin(recommenders): { repoServer+: { vpa+: { recommenders+: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      withStartupBoost(startupBoost): { repoServer+: { vpa+: { startupBoost: startupBoost } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      //
      // **Note:** This function merges passed data with existing values
      withStartupBoostMixin(startupBoost): { repoServer+: { vpa+: { startupBoost+: startupBoost } } },
      // One of the VPA operation modes Ref: https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically Note: Recreate update mode requires more than one replica unless the min-replicas VPA controller flag is overridden
      //
      // Default: `"Initial"`
      withUpdateMode(updateMode): { repoServer+: { vpa+: { updateMode: updateMode } } },
    },
    // Assign custom [affinity] rules to the deployment (default: `{}` (defaults to global.affinity preset))
    withAffinity(affinity): { repoServer+: { affinity: affinity } },
    // Assign custom [affinity] rules to the deployment (default: `{}` (defaults to global.affinity preset))
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { repoServer+: { affinity+: affinity } },
    // Automount API credentials for the Service Account into the pod. Always mounted when `repoServer.rbac` is not empty or `repoServer.clusterRoleRules.enabled` is true.
    //
    // Default: `false`
    withAutomountServiceAccountToken(automountServiceAccountToken): { repoServer+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAutoscaling(autoscaling): { repoServer+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { repoServer+: { autoscaling+: autoscaling } },
    withCertificateSecret(certificateSecret): { repoServer+: { certificateSecret: certificateSecret } },
    // **Note:** This function merges passed data with existing values
    withCertificateSecretMixin(certificateSecret): { repoServer+: { certificateSecret+: certificateSecret } },
    withClusterRoleRules(clusterRoleRules): { repoServer+: { clusterRoleRules: clusterRoleRules } },
    // **Note:** This function merges passed data with existing values
    withClusterRoleRulesMixin(clusterRoleRules): { repoServer+: { clusterRoleRules+: clusterRoleRules } },
    withContainerPorts(containerPorts): { repoServer+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { repoServer+: { containerPorts+: containerPorts } },
    // Repo server container-level security context (default: See [values.yaml])
    withContainerSecurityContext(containerSecurityContext): { repoServer+: { containerSecurityContext: containerSecurityContext } },
    // Repo server container-level security context (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { repoServer+: { containerSecurityContext+: containerSecurityContext } },
    withCopyutil(copyutil): { repoServer+: { copyutil: copyutil } },
    // **Note:** This function merges passed data with existing values
    withCopyutilMixin(copyutil): { repoServer+: { copyutil+: copyutil } },
    // Annotations to be added to repo server Deployment
    withDeploymentAnnotations(deploymentAnnotations): { repoServer+: { deploymentAnnotations: deploymentAnnotations } },
    // Annotations to be added to repo server Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { repoServer+: { deploymentAnnotations+: deploymentAnnotations } },
    // Labels for the repo server Deployment
    withDeploymentLabels(deploymentLabels): { repoServer+: { deploymentLabels: deploymentLabels } },
    // Labels for the repo server Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentLabelsMixin(deploymentLabels): { repoServer+: { deploymentLabels+: deploymentLabels } },
    // Deployment strategy to be added to the repo server Deployment
    withDeploymentStrategy(deploymentStrategy): { repoServer+: { deploymentStrategy: deploymentStrategy } },
    // Deployment strategy to be added to the repo server Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentStrategyMixin(deploymentStrategy): { repoServer+: { deploymentStrategy+: deploymentStrategy } },
    // [DNS configuration]
    withDnsConfig(dnsConfig): { repoServer+: { dnsConfig: dnsConfig } },
    // [DNS configuration]
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { repoServer+: { dnsConfig+: dnsConfig } },
    // Alternative DNS policy for Repo server pods
    //
    // Default: `"ClusterFirst"`
    withDnsPolicy(dnsPolicy): { repoServer+: { dnsPolicy: dnsPolicy } },
    withEmptyDir(emptyDir): { repoServer+: { emptyDir: emptyDir } },
    // **Note:** This function merges passed data with existing values
    withEmptyDirMixin(emptyDir): { repoServer+: { emptyDir+: emptyDir } },
    // Environment variables to pass to repo server
    withEnv(env): { repoServer+: { env: if std.isArray(v=env) then env else [env] } },
    // envFrom to pass to repo server (default: `[]` (See [values.yaml]))
    withEnvFrom(envFrom): { repoServer+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // envFrom to pass to repo server (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withEnvFromMixin(envFrom): { repoServer+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Environment variables to pass to repo server
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { repoServer+: { env+: if std.isArray(v=env) then env else [env] } },
    // Volumes to be used in replacement of emptydir on default volumes
    withExistingVolumes(existingVolumes): { repoServer+: { existingVolumes: existingVolumes } },
    // Volumes to be used in replacement of emptydir on default volumes
    //
    // **Note:** This function merges passed data with existing values
    withExistingVolumesMixin(existingVolumes): { repoServer+: { existingVolumes+: existingVolumes } },
    // Additional command line arguments to pass to repo server
    withExtraArgs(extraArgs): { repoServer+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional command line arguments to pass to repo server
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { repoServer+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional containers to be added to the repo server pod Ref: https://argo-cd.readthedocs.io/en/stable/user-guide/config-management-plugins/ Note: Supports use of custom Helm templates
    withExtraContainers(extraContainers): { repoServer+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Additional containers to be added to the repo server pod Ref: https://argo-cd.readthedocs.io/en/stable/user-guide/config-management-plugins/ Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { repoServer+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Host Network for Repo server pods
    //
    // Default: `false`
    withHostNetwork(hostNetwork): { repoServer+: { hostNetwork: hostNetwork } },
    withImage(image): { repoServer+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { repoServer+: { image+: image } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    withImagePullSecrets(imagePullSecrets): { repoServer+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { repoServer+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Init containers to add to the repo server pods
    withInitContainers(initContainers): { repoServer+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Init containers to add to the repo server pods
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { repoServer+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Specify postStart and preStop lifecycle hooks for your argo-repo-server container
    withLifecycle(lifecycle): { repoServer+: { lifecycle: lifecycle } },
    // Specify postStart and preStop lifecycle hooks for your argo-repo-server container
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleMixin(lifecycle): { repoServer+: { lifecycle+: lifecycle } },
    withLivenessProbe(livenessProbe): { repoServer+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { repoServer+: { livenessProbe+: livenessProbe } },
    withMetrics(metrics): { repoServer+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { repoServer+: { metrics+: metrics } },
    // Repo server name
    //
    // Default: `"repo-server"`
    withName(name): { repoServer+: { name: name } },
    withNetworkPolicy(networkPolicy): { repoServer+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { repoServer+: { networkPolicy+: networkPolicy } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    withNodeSelector(nodeSelector): { repoServer+: { nodeSelector: nodeSelector } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { repoServer+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { repoServer+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { repoServer+: { pdb+: pdb } },
    // Annotations to be added to repo server pods
    withPodAnnotations(podAnnotations): { repoServer+: { podAnnotations: podAnnotations } },
    // Annotations to be added to repo server pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { repoServer+: { podAnnotations+: podAnnotations } },
    // Labels to be added to repo server pods
    withPodLabels(podLabels): { repoServer+: { podLabels: podLabels } },
    // Labels to be added to repo server pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { repoServer+: { podLabels+: podLabels } },
    // Priority class for the repo server pods (default: `""` (defaults to global.priorityClassName))
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { repoServer+: { priorityClassName: priorityClassName } },
    // Repo server rbac rules
    withRbac(rbac): { repoServer+: { rbac: if std.isArray(v=rbac) then rbac else [rbac] } },
    // Repo server rbac rules
    //
    // **Note:** This function appends passed data to existing values
    withRbacMixin(rbac): { repoServer+: { rbac+: if std.isArray(v=rbac) then rbac else [rbac] } },
    withReadinessProbe(readinessProbe): { repoServer+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { repoServer+: { readinessProbe+: readinessProbe } },
    // The number of repo server pods to run
    //
    // Default: `1`
    withReplicas(replicas): { repoServer+: { replicas: replicas } },
    // Resource limits and requests for the repo server pods
    withResources(resources): { repoServer+: { resources: resources } },
    // Resource limits and requests for the repo server pods
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { repoServer+: { resources+: resources } },
    // Runtime class name for the repo server (default: `""` (defaults to global.runtimeClassName))
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { repoServer+: { runtimeClassName: runtimeClassName } },
    withService(service): { repoServer+: { service: service } },
    withServiceAccount(serviceAccount): { repoServer+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { repoServer+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { repoServer+: { service+: service } },
    withStartupProbe(startupProbe): { repoServer+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { repoServer+: { startupProbe+: startupProbe } },
    // terminationGracePeriodSeconds for container lifecycle hook
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { repoServer+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    withTolerations(tolerations): { repoServer+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { repoServer+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Assign custom [TopologySpreadConstraints] rules to the repo server (default: `[]` (defaults to global.topologySpreadConstraints))
    withTopologySpreadConstraints(topologySpreadConstraints): { repoServer+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Assign custom [TopologySpreadConstraints] rules to the repo server (default: `[]` (defaults to global.topologySpreadConstraints))
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { repoServer+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Toggle the usage of a ephemeral Helm working directory
    //
    // Default: `true`
    withUseEphemeralHelmWorkingDir(useEphemeralHelmWorkingDir): { repoServer+: { useEphemeralHelmWorkingDir: useEphemeralHelmWorkingDir } },
    // Additional volumeMounts to the repo server main container
    withVolumeMounts(volumeMounts): { repoServer+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumeMounts to the repo server main container
    //
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { repoServer+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumes to the repo server pod
    withVolumes(volumes): { repoServer+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Additional volumes to the repo server pod
    //
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { repoServer+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
    withVpa(vpa): { repoServer+: { vpa: vpa } },
    // **Note:** This function merges passed data with existing values
    withVpaMixin(vpa): { repoServer+: { vpa+: vpa } },
  },
  server: {
    autoscaling: {
      // Transforms each element using the function f.
      mapMetrics(f): { server+: { autoscaling+: { metrics: std.map(f, super.metrics) } } },
      // Configures the scaling behavior of the target in both Up and Down directions.
      withBehavior(behavior): { server+: { autoscaling+: { behavior: behavior } } },
      // Configures the scaling behavior of the target in both Up and Down directions.
      //
      // **Note:** This function merges passed data with existing values
      withBehaviorMixin(behavior): { server+: { autoscaling+: { behavior+: behavior } } },
      // Enable Horizontal Pod Autoscaler ([HPA]) for the Argo CD server
      //
      // Default: `false`
      withEnabled(enabled): { server+: { autoscaling+: { enabled: enabled } } },
      // Maximum number of replicas for the Argo CD server [HPA]
      //
      // Default: `5`
      withMaxReplicas(maxReplicas): { server+: { autoscaling+: { maxReplicas: maxReplicas } } },
      // Configures custom HPA metrics for the Argo CD server Ref: https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/
      withMetrics(metrics): { server+: { autoscaling+: { metrics: if std.isArray(v=metrics) then metrics else [metrics] } } },
      // Configures custom HPA metrics for the Argo CD server Ref: https://kubernetes.io/docs/tasks/run-application/horizontal-pod-autoscale/
      //
      // **Note:** This function appends passed data to existing values
      withMetricsMixin(metrics): { server+: { autoscaling+: { metrics+: if std.isArray(v=metrics) then metrics else [metrics] } } },
      // Minimum number of replicas for the Argo CD server [HPA]
      //
      // Default: `1`
      withMinReplicas(minReplicas): { server+: { autoscaling+: { minReplicas: minReplicas } } },
      // Average CPU utilization percentage for the Argo CD server [HPA]
      //
      // Default: `50`
      withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { server+: { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } } },
      // Average memory utilization percentage for the Argo CD server [HPA]
      //
      // Default: `50`
      withTargetMemoryUtilizationPercentage(targetMemoryUtilizationPercentage): { server+: { autoscaling+: { targetMemoryUtilizationPercentage: targetMemoryUtilizationPercentage } } },
    },
    backendTLSPolicy: {
      // Transforms each element using the function f.
      mapTargetRefs(f): { server+: { backendTLSPolicy+: { targetRefs: std.map(f, super.targetRefs) } } },
      // Additional BackendTLSPolicy annotations
      withAnnotations(annotations): { server+: { backendTLSPolicy+: { annotations: annotations } } },
      // Additional BackendTLSPolicy annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { backendTLSPolicy+: { annotations+: annotations } } },
      // Enable BackendTLSPolicy resource for Argo CD server (Gateway API)
      //
      // Default: `false`
      withEnabled(enabled): { server+: { backendTLSPolicy+: { enabled: enabled } } },
      // Additional BackendTLSPolicy labels
      withLabels(labels): { server+: { backendTLSPolicy+: { labels: labels } } },
      // Additional BackendTLSPolicy labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { backendTLSPolicy+: { labels+: labels } } },
      // Target references for the BackendTLSPolicy (default: `[]` (See [values.yaml]))
      withTargetRefs(targetRefs): { server+: { backendTLSPolicy+: { targetRefs: if std.isArray(v=targetRefs) then targetRefs else [targetRefs] } } },
      // Target references for the BackendTLSPolicy (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withTargetRefsMixin(targetRefs): { server+: { backendTLSPolicy+: { targetRefs+: if std.isArray(v=targetRefs) then targetRefs else [targetRefs] } } },
      // TLS validation configuration (default: `{}` (See [values.yaml]))
      withValidation(validation): { server+: { backendTLSPolicy+: { validation: validation } } },
      // TLS validation configuration (default: `{}` (See [values.yaml]))
      //
      // **Note:** This function merges passed data with existing values
      withValidationMixin(validation): { server+: { backendTLSPolicy+: { validation+: validation } } },
    },
    certificate: {
      issuer: {
        // Certificate issuer group. Set if using an external issuer. Eg. `cert-manager.io`
        //
        // Default: `""`
        withGroup(group): { server+: { certificate+: { issuer+: { group: group } } } },
        // Certificate issuer kind. Either `Issuer` or `ClusterIssuer`
        //
        // Default: `""`
        withKind(kind): { server+: { certificate+: { issuer+: { kind: kind } } } },
        // Certificate issuer name. Eg. `letsencrypt`
        //
        // Default: `""`
        withName(name): { server+: { certificate+: { issuer+: { name: name } } } },
      },
      // Transforms each element using the function f.
      mapAdditionalHosts(f): { server+: { certificate+: { additionalHosts: std.map(f, super.additionalHosts) } } },
      // Transforms each element using the function f.
      mapUsages(f): { server+: { certificate+: { usages: std.map(f, super.usages) } } },
      privateKey: {
        // Algorithm used to generate certificate private key. One of: `RSA`, `Ed25519` or `ECDSA`
        //
        // Default: `"RSA"`
        withAlgorithm(algorithm): { server+: { certificate+: { privateKey+: { algorithm: algorithm } } } },
        // The private key cryptography standards (PKCS) encoding for private key. Either: `PCKS1` or `PKCS8`
        //
        // Default: `"PKCS1"`
        withEncoding(encoding): { server+: { certificate+: { privateKey+: { encoding: encoding } } } },
        // Rotation policy of private key when certificate is re-issued. Either: `Never` or `Always`
        //
        // Default: `"Never"`
        withRotationPolicy(rotationPolicy): { server+: { certificate+: { privateKey+: { rotationPolicy: rotationPolicy } } } },
        // Key bit size of the private key. If algorithm is set to `Ed25519`, size is ignored.
        //
        // Default: `2048`
        withSize(size): { server+: { certificate+: { privateKey+: { size: size } } } },
      },
      // Certificate Subject Alternate Names (SANs)
      withAdditionalHosts(additionalHosts): { server+: { certificate+: { additionalHosts: if std.isArray(v=additionalHosts) then additionalHosts else [additionalHosts] } } },
      // Certificate Subject Alternate Names (SANs)
      //
      // **Note:** This function appends passed data to existing values
      withAdditionalHostsMixin(additionalHosts): { server+: { certificate+: { additionalHosts+: if std.isArray(v=additionalHosts) then additionalHosts else [additionalHosts] } } },
      // Annotations to be applied to the Server Certificate
      withAnnotations(annotations): { server+: { certificate+: { annotations: annotations } } },
      // Annotations to be applied to the Server Certificate
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { certificate+: { annotations+: annotations } } },
      // Certificate primary domain (commonName) (default: `""` (defaults to global.domain))
      //
      // Default: `""`
      withDomain(domain): { server+: { certificate+: { domain: domain } } },
      // The requested 'duration' (i.e. lifetime) of the certificate. (default: `""` (defaults to 2160h = 90d if not specified))
      //
      // Default: `""`
      withDuration(duration): { server+: { certificate+: { duration: duration } } },
      // Deploy a Certificate resource (requires cert-manager)
      //
      // Default: `false`
      withEnabled(enabled): { server+: { certificate+: { enabled: enabled } } },
      withIssuer(issuer): { server+: { certificate+: { issuer: issuer } } },
      // **Note:** This function merges passed data with existing values
      withIssuerMixin(issuer): { server+: { certificate+: { issuer+: issuer } } },
      withPrivateKey(privateKey): { server+: { certificate+: { privateKey: privateKey } } },
      // **Note:** This function merges passed data with existing values
      withPrivateKeyMixin(privateKey): { server+: { certificate+: { privateKey+: privateKey } } },
      // How long before the expiry a certificate should be renewed. (default: `""` (defaults to 360h = 15d if not specified))
      //
      // Default: `""`
      withRenewBefore(renewBefore): { server+: { certificate+: { renewBefore: renewBefore } } },
      // Annotations that allow the certificate to be composed from data residing in existing Kubernetes Resources
      withSecretTemplateAnnotations(secretTemplateAnnotations): { server+: { certificate+: { secretTemplateAnnotations: secretTemplateAnnotations } } },
      // Annotations that allow the certificate to be composed from data residing in existing Kubernetes Resources
      //
      // **Note:** This function merges passed data with existing values
      withSecretTemplateAnnotationsMixin(secretTemplateAnnotations): { server+: { certificate+: { secretTemplateAnnotations+: secretTemplateAnnotations } } },
      // Usages for the certificate Ref: https://cert-manager.io/docs/reference/api-docs/#cert-manager.io/v1.KeyUsage
      withUsages(usages): { server+: { certificate+: { usages: if std.isArray(v=usages) then usages else [usages] } } },
      // Usages for the certificate Ref: https://cert-manager.io/docs/reference/api-docs/#cert-manager.io/v1.KeyUsage
      //
      // **Note:** This function appends passed data to existing values
      withUsagesMixin(usages): { server+: { certificate+: { usages+: if std.isArray(v=usages) then usages else [usages] } } },
    },
    certificateSecret: {
      // Annotations to be added to argocd-server-tls secret
      withAnnotations(annotations): { server+: { certificateSecret+: { annotations: annotations } } },
      // Annotations to be added to argocd-server-tls secret
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { certificateSecret+: { annotations+: annotations } } },
      // Certificate data
      //
      // Default: `""`
      withCrt(crt): { server+: { certificateSecret+: { crt: crt } } },
      // Create argocd-server-tls secret
      //
      // Default: `false`
      withEnabled(enabled): { server+: { certificateSecret+: { enabled: enabled } } },
      // Private Key of the certificate
      //
      // Default: `""`
      withKey(key): { server+: { certificateSecret+: { key: key } } },
      // Labels to be added to argocd-server-tls secret
      withLabels(labels): { server+: { certificateSecret+: { labels: labels } } },
      // Labels to be added to argocd-server-tls secret
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { certificateSecret+: { labels+: labels } } },
    },
    clusterRoleRules: {
      // Transforms each element using the function f.
      mapRules(f): { server+: { clusterRoleRules+: { rules: std.map(f, super.rules) } } },
      // Enable custom rules for the server's ClusterRole resource
      //
      // Default: `false`
      withEnabled(enabled): { server+: { clusterRoleRules+: { enabled: enabled } } },
      // List of custom rules for the server's ClusterRole resource
      withRules(rules): { server+: { clusterRoleRules+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // List of custom rules for the server's ClusterRole resource
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { server+: { clusterRoleRules+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    containerPorts: {
      // Metrics container port
      //
      // Default: `8083`
      withMetrics(metrics): { server+: { containerPorts+: { metrics: metrics } } },
      // Server container port
      //
      // Default: `8080`
      withServer(server): { server+: { containerPorts+: { server: server } } },
    },
    // Server container-level security context (default: See [values.yaml])
    containerSecurityContext: {
      capabilities: {
        // Transforms each element using the function f.
        mapDrop(f): { server+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } },
        withDrop(drop): { server+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } },
        // **Note:** This function appends passed data to existing values
        withDropMixin(drop): { server+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } },
      },
      seccompProfile: {
        // Default: `"RuntimeDefault"`
        withType(type): { server+: { containerSecurityContext+: { seccompProfile+: { type: type } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { server+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withCapabilities(capabilities): { server+: { containerSecurityContext+: { capabilities: capabilities } } },
      // **Note:** This function merges passed data with existing values
      withCapabilitiesMixin(capabilities): { server+: { containerSecurityContext+: { capabilities+: capabilities } } },
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { server+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      // Default: `true`
      withRunAsNonRoot(runAsNonRoot): { server+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } },
      withSeccompProfile(seccompProfile): { server+: { containerSecurityContext+: { seccompProfile: seccompProfile } } },
      // **Note:** This function merges passed data with existing values
      withSeccompProfileMixin(seccompProfile): { server+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } },
    },
    emptyDir: {
      // EmptyDir size limit for the Argo CD server (default: `""` (defaults not set if not specified i.e. no size limit))
      //
      // Default: `""`
      withSizeLimit(sizeLimit): { server+: { emptyDir+: { sizeLimit: sizeLimit } } },
    },
    extensions: {
      // Server UI extensions container-level security context (default: See [values.yaml])
      containerSecurityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapDrop(f): { server+: { extensions+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          withDrop(drop): { server+: { extensions+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { server+: { extensions+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { server+: { extensions+: { containerSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        // Default: `false`
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { server+: { extensions+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { server+: { extensions+: { containerSecurityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { server+: { extensions+: { containerSecurityContext+: { capabilities+: capabilities } } } },
        // Default: `true`
        withReadOnlyRootFilesystem(readOnlyRootFilesystem): { server+: { extensions+: { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } } },
        // Default: `true`
        withRunAsNonRoot(runAsNonRoot): { server+: { extensions+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } } },
        // Default: `1000`
        withRunAsUser(runAsUser): { server+: { extensions+: { containerSecurityContext+: { runAsUser: runAsUser } } } },
        withSeccompProfile(seccompProfile): { server+: { extensions+: { containerSecurityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { server+: { extensions+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } } },
      },
      image: {
        // Image pull policy for extensions (default: `""` (defaults to global.image.imagePullPolicy))
        //
        // Default: `""`
        withImagePullPolicy(imagePullPolicy): { server+: { extensions+: { image+: { imagePullPolicy: imagePullPolicy } } } },
        // Repository to use for extension installer image
        //
        // Default: `"quay.io/argoprojlabs/argocd-extension-installer"`
        withRepository(repository): { server+: { extensions+: { image+: { repository: repository } } } },
        // Tag to use for extension installer image
        //
        // Default: `"v1.1.0"`
        withTag(tag): { server+: { extensions+: { image+: { tag: tag } } } },
      },
      // Transforms each element using the function f.
      mapExtensionList(f): { server+: { extensions+: { extensionList: std.map(f, super.extensionList) } } },
      // Server UI extensions container-level security context (default: See [values.yaml])
      withContainerSecurityContext(containerSecurityContext): { server+: { extensions+: { containerSecurityContext: containerSecurityContext } } },
      // Server UI extensions container-level security context (default: See [values.yaml])
      //
      // **Note:** This function merges passed data with existing values
      withContainerSecurityContextMixin(containerSecurityContext): { server+: { extensions+: { containerSecurityContext+: containerSecurityContext } } },
      // Enable support for Argo CD extensions
      //
      // Default: `false`
      withEnabled(enabled): { server+: { extensions+: { enabled: enabled } } },
      // Extensions for Argo CD (default: `[]` (See [values.yaml]))
      withExtensionList(extensionList): { server+: { extensions+: { extensionList: if std.isArray(v=extensionList) then extensionList else [extensionList] } } },
      // Extensions for Argo CD (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withExtensionListMixin(extensionList): { server+: { extensions+: { extensionList+: if std.isArray(v=extensionList) then extensionList else [extensionList] } } },
      withImage(image): { server+: { extensions+: { image: image } } },
      // **Note:** This function merges passed data with existing values
      withImageMixin(image): { server+: { extensions+: { image+: image } } },
      // Resource limits and requests for the argocd-extensions container
      withResources(resources): { server+: { extensions+: { resources: resources } } },
      // Resource limits and requests for the argocd-extensions container
      //
      // **Note:** This function merges passed data with existing values
      withResourcesMixin(resources): { server+: { extensions+: { resources+: resources } } },
    },
    grpcroute: {
      // Transforms each element using the function f.
      mapHostnames(f): { server+: { grpcroute+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { server+: { grpcroute+: { parentRefs: std.map(f, super.parentRefs) } } },
      // Transforms each element using the function f.
      mapRules(f): { server+: { grpcroute+: { rules: std.map(f, super.rules) } } },
      // Helpers to construct a single item of `rules`.
      //
      // GRPCRoute rules configuration (default: `[]` (See [values.yaml]))
      rules: {
        // Transforms each element using the function f.
        mapMatches(f): { matches: std.map(f, super.matches) },
        // Helpers to construct a single item of `matches`.
        matches: {
          method: {
            // Default: `"Exact"`
            withType(type): { method+: { type: type } },
          },
          withMethod(method): { method: method },
          // **Note:** This function merges passed data with existing values
          withMethodMixin(method): { method+: method },
        },
        withMatches(matches): { matches: if std.isArray(v=matches) then matches else [matches] },
        // **Note:** This function appends passed data to existing values
        withMatchesMixin(matches): { matches+: if std.isArray(v=matches) then matches else [matches] },
      },
      // Additional GRPCRoute annotations
      withAnnotations(annotations): { server+: { grpcroute+: { annotations: annotations } } },
      // Additional GRPCRoute annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { grpcroute+: { annotations+: annotations } } },
      // Enable GRPCRoute resource for Argo CD server (Gateway API)
      //
      // Default: `false`
      withEnabled(enabled): { server+: { grpcroute+: { enabled: enabled } } },
      // List of hostnames for the GRPCRoute (default: `[]` (See [values.yaml]))
      withHostnames(hostnames): { server+: { grpcroute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // List of hostnames for the GRPCRoute (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { server+: { grpcroute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // Additional GRPCRoute labels
      withLabels(labels): { server+: { grpcroute+: { labels: labels } } },
      // Additional GRPCRoute labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { grpcroute+: { labels+: labels } } },
      // Gateway API parentRefs for the GRPCRoute Must reference an existing Gateway (default: `[]` (See [values.yaml]))
      withParentRefs(parentRefs): { server+: { grpcroute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // Gateway API parentRefs for the GRPCRoute Must reference an existing Gateway (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { server+: { grpcroute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // GRPCRoute rules configuration (default: `[]` (See [values.yaml]))
      withRules(rules): { server+: { grpcroute+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // GRPCRoute rules configuration (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { server+: { grpcroute+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    httproute: {
      // Transforms each element using the function f.
      mapHostnames(f): { server+: { httproute+: { hostnames: std.map(f, super.hostnames) } } },
      // Transforms each element using the function f.
      mapParentRefs(f): { server+: { httproute+: { parentRefs: std.map(f, super.parentRefs) } } },
      // Transforms each element using the function f.
      mapRules(f): { server+: { httproute+: { rules: std.map(f, super.rules) } } },
      // Helpers to construct a single item of `rules`.
      //
      // HTTPRoute rules configuration (default: `[]` (See [values.yaml]))
      rules: {
        // Transforms each element using the function f.
        mapMatches(f): { matches: std.map(f, super.matches) },
        // Helpers to construct a single item of `matches`.
        matches: {
          path: {
            // Default: `"PathPrefix"`
            withType(type): { path+: { type: type } },
            // Default: `"/"`
            withValue(value): { path+: { value: value } },
          },
          withPath(path): { path: path },
          // **Note:** This function merges passed data with existing values
          withPathMixin(path): { path+: path },
        },
        withMatches(matches): { matches: if std.isArray(v=matches) then matches else [matches] },
        // **Note:** This function appends passed data to existing values
        withMatchesMixin(matches): { matches+: if std.isArray(v=matches) then matches else [matches] },
      },
      // Additional HTTPRoute annotations
      withAnnotations(annotations): { server+: { httproute+: { annotations: annotations } } },
      // Additional HTTPRoute annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { httproute+: { annotations+: annotations } } },
      // Enable HTTPRoute resource for Argo CD server (Gateway API)
      //
      // Default: `false`
      withEnabled(enabled): { server+: { httproute+: { enabled: enabled } } },
      // List of hostnames for the HTTPRoute (default: `[]` (See [values.yaml]))
      withHostnames(hostnames): { server+: { httproute+: { hostnames: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // List of hostnames for the HTTPRoute (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withHostnamesMixin(hostnames): { server+: { httproute+: { hostnames+: if std.isArray(v=hostnames) then hostnames else [hostnames] } } },
      // Additional HTTPRoute labels
      withLabels(labels): { server+: { httproute+: { labels: labels } } },
      // Additional HTTPRoute labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { httproute+: { labels+: labels } } },
      // Gateway API parentRefs for the HTTPRoute Must reference an existing Gateway (default: `[]` (See [values.yaml]))
      withParentRefs(parentRefs): { server+: { httproute+: { parentRefs: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // Gateway API parentRefs for the HTTPRoute Must reference an existing Gateway (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withParentRefsMixin(parentRefs): { server+: { httproute+: { parentRefs+: if std.isArray(v=parentRefs) then parentRefs else [parentRefs] } } },
      // HTTPRoute rules configuration (default: `[]` (See [values.yaml]))
      withRules(rules): { server+: { httproute+: { rules: if std.isArray(v=rules) then rules else [rules] } } },
      // HTTPRoute rules configuration (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withRulesMixin(rules): { server+: { httproute+: { rules+: if std.isArray(v=rules) then rules else [rules] } } },
    },
    image: {
      // Image pull policy for the Argo CD server (default: `""` (defaults to global.image.imagePullPolicy))
      //
      // Default: `""`
      withImagePullPolicy(imagePullPolicy): { server+: { image+: { imagePullPolicy: imagePullPolicy } } },
      // Repository to use for the Argo CD server (default: `""` (defaults to global.image.repository))
      //
      // Default: `""`
      withRepository(repository): { server+: { image+: { repository: repository } } },
      // Tag to use for the Argo CD server (default: `""` (defaults to global.image.tag))
      //
      // Default: `""`
      withTag(tag): { server+: { image+: { tag: tag } } },
    },
    ingress: {
      aws: {
        // Backend protocol version for the AWS ALB gRPC service This tells AWS to send traffic from the ALB using gRPC. For more information: https://docs.aws.amazon.com/elasticloadbalancing/latest/application/target-group-health-checks.html#health-check-settings
        //
        // Default: `"GRPC"`
        withBackendProtocolVersion(backendProtocolVersion): { server+: { ingress+: { aws+: { backendProtocolVersion: backendProtocolVersion } } } },
        // Annotations for the AWS ALB gRPC service Allows adding custom annotations to the gRPC service for integrations like DataDog, Prometheus, etc.
        withServiceAnnotations(serviceAnnotations): { server+: { ingress+: { aws+: { serviceAnnotations: serviceAnnotations } } } },
        // Annotations for the AWS ALB gRPC service Allows adding custom annotations to the gRPC service for integrations like DataDog, Prometheus, etc.
        //
        // **Note:** This function merges passed data with existing values
        withServiceAnnotationsMixin(serviceAnnotations): { server+: { ingress+: { aws+: { serviceAnnotations+: serviceAnnotations } } } },
        // Service type for the AWS ALB gRPC service Can be of type NodePort or ClusterIP depending on which mode you are running. Instance mode needs type NodePort, IP mode needs type ClusterIP Ref: https://kubernetes-sigs.github.io/aws-load-balancer-controller/v2.2/how-it-works/#ingress-traffic
        //
        // Default: `"NodePort"`
        withServiceType(serviceType): { server+: { ingress+: { aws+: { serviceType: serviceType } } } },
      },
      gke: {
        managedCertificate: {
          // Transforms each element using the function f.
          mapExtraDomains(f): { server+: { ingress+: { gke+: { managedCertificate+: { extraDomains: std.map(f, super.extraDomains) } } } } },
          // Create ManagedCertificate resource and annotations for Google Load balancer Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/managed-certs
          //
          // Default: `true`
          withCreate(create): { server+: { ingress+: { gke+: { managedCertificate+: { create: create } } } } },
          // Additional domains for ManagedCertificate resource
          withExtraDomains(extraDomains): { server+: { ingress+: { gke+: { managedCertificate+: { extraDomains: if std.isArray(v=extraDomains) then extraDomains else [extraDomains] } } } } },
          // Additional domains for ManagedCertificate resource
          //
          // **Note:** This function appends passed data to existing values
          withExtraDomainsMixin(extraDomains): { server+: { ingress+: { gke+: { managedCertificate+: { extraDomains+: if std.isArray(v=extraDomains) then extraDomains else [extraDomains] } } } } },
        },
        // Google [BackendConfig] resource, for use with the GKE Ingress Controller (default: `{}` (See [values.yaml]))
        withBackendConfig(backendConfig): { server+: { ingress+: { gke+: { backendConfig: backendConfig } } } },
        // Google [BackendConfig] resource, for use with the GKE Ingress Controller (default: `{}` (See [values.yaml]))
        //
        // **Note:** This function merges passed data with existing values
        withBackendConfigMixin(backendConfig): { server+: { ingress+: { gke+: { backendConfig+: backendConfig } } } },
        // Google [FrontendConfig] resource, for use with the GKE Ingress Controller (default: `{}` (See [values.yaml]))
        withFrontendConfig(frontendConfig): { server+: { ingress+: { gke+: { frontendConfig: frontendConfig } } } },
        // Google [FrontendConfig] resource, for use with the GKE Ingress Controller (default: `{}` (See [values.yaml]))
        //
        // **Note:** This function merges passed data with existing values
        withFrontendConfigMixin(frontendConfig): { server+: { ingress+: { gke+: { frontendConfig+: frontendConfig } } } },
        withManagedCertificate(managedCertificate): { server+: { ingress+: { gke+: { managedCertificate: managedCertificate } } } },
        // **Note:** This function merges passed data with existing values
        withManagedCertificateMixin(managedCertificate): { server+: { ingress+: { gke+: { managedCertificate+: managedCertificate } } } },
      },
      // Transforms each element using the function f.
      mapExtraHosts(f): { server+: { ingress+: { extraHosts: std.map(f, super.extraHosts) } } },
      // Transforms each element using the function f.
      mapExtraPaths(f): { server+: { ingress+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapExtraRules(f): { server+: { ingress+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapExtraTls(f): { server+: { ingress+: { extraTls: std.map(f, super.extraTls) } } },
      // Additional ingress annotations Ref: https://argo-cd.readthedocs.io/en/stable/operator-manual/ingress/#option-1-ssl-passthrough
      withAnnotations(annotations): { server+: { ingress+: { annotations: annotations } } },
      // Additional ingress annotations Ref: https://argo-cd.readthedocs.io/en/stable/operator-manual/ingress/#option-1-ssl-passthrough
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { ingress+: { annotations+: annotations } } },
      withAws(aws): { server+: { ingress+: { aws: aws } } },
      // **Note:** This function merges passed data with existing values
      withAwsMixin(aws): { server+: { ingress+: { aws+: aws } } },
      // Specific implementation for ingress controller. One of `generic`, `aws` or `gke` Additional configuration might be required in related configuration sections
      //
      // Default: `"generic"`
      withController(controller): { server+: { ingress+: { controller: controller } } },
      // Enable an ingress resource for the Argo CD server
      //
      // Default: `false`
      withEnabled(enabled): { server+: { ingress+: { enabled: enabled } } },
      // The list of additional hostnames to be covered by ingress record (default: `[]` (See [values.yaml]))
      withExtraHosts(extraHosts): { server+: { ingress+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // The list of additional hostnames to be covered by ingress record (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withExtraHostsMixin(extraHosts): { server+: { ingress+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // Additional ingress paths (default: `[]` (See [values.yaml]))
      withExtraPaths(extraPaths): { server+: { ingress+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Additional ingress paths (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { server+: { ingress+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Additional ingress rules (default: `[]` (See [values.yaml]))
      withExtraRules(extraRules): { server+: { ingress+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Additional ingress rules (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { server+: { ingress+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Additional TLS configuration (default: `[]` (See [values.yaml]))
      withExtraTls(extraTls): { server+: { ingress+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // Additional TLS configuration (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withExtraTlsMixin(extraTls): { server+: { ingress+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      withGke(gke): { server+: { ingress+: { gke: gke } } },
      // **Note:** This function merges passed data with existing values
      withGkeMixin(gke): { server+: { ingress+: { gke+: gke } } },
      // Argo CD server hostname (default: `""` (defaults to global.domain))
      //
      // Default: `""`
      withHostname(hostname): { server+: { ingress+: { hostname: hostname } } },
      // Defines which ingress controller will implement the resource
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { server+: { ingress+: { ingressClassName: ingressClassName } } },
      // Additional ingress labels
      withLabels(labels): { server+: { ingress+: { labels: labels } } },
      // Additional ingress labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { ingress+: { labels+: labels } } },
      // The path to Argo CD server
      //
      // Default: `"/"`
      withPath(path): { server+: { ingress+: { path: path } } },
      // Ingress path type. One of `Exact`, `Prefix` or `ImplementationSpecific`
      //
      // Default: `"Prefix"`
      withPathType(pathType): { server+: { ingress+: { pathType: pathType } } },
      // Enable TLS configuration for the hostname defined at `server.ingress.hostname` TLS certificate will be retrieved from a TLS secret `argocd-server-tls` You can create this secret via `certificate` or `certificateSecret` option
      //
      // Default: `false`
      withTls(tls): { server+: { ingress+: { tls: tls } } },
    },
    ingressGrpc: {
      // Transforms each element using the function f.
      mapExtraHosts(f): { server+: { ingressGrpc+: { extraHosts: std.map(f, super.extraHosts) } } },
      // Transforms each element using the function f.
      mapExtraPaths(f): { server+: { ingressGrpc+: { extraPaths: std.map(f, super.extraPaths) } } },
      // Transforms each element using the function f.
      mapExtraRules(f): { server+: { ingressGrpc+: { extraRules: std.map(f, super.extraRules) } } },
      // Transforms each element using the function f.
      mapExtraTls(f): { server+: { ingressGrpc+: { extraTls: std.map(f, super.extraTls) } } },
      // Additional ingress annotations for dedicated [gRPC-ingress]
      withAnnotations(annotations): { server+: { ingressGrpc+: { annotations: annotations } } },
      // Additional ingress annotations for dedicated [gRPC-ingress]
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { ingressGrpc+: { annotations+: annotations } } },
      // Enable an ingress resource for the Argo CD server for dedicated [gRPC-ingress]
      //
      // Default: `false`
      withEnabled(enabled): { server+: { ingressGrpc+: { enabled: enabled } } },
      // The list of additional hostnames to be covered by ingress record (default: `[]` (See [values.yaml]))
      withExtraHosts(extraHosts): { server+: { ingressGrpc+: { extraHosts: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // The list of additional hostnames to be covered by ingress record (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withExtraHostsMixin(extraHosts): { server+: { ingressGrpc+: { extraHosts+: if std.isArray(v=extraHosts) then extraHosts else [extraHosts] } } },
      // Additional ingress paths for dedicated [gRPC-ingress] (default: `[]` (See [values.yaml]))
      withExtraPaths(extraPaths): { server+: { ingressGrpc+: { extraPaths: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Additional ingress paths for dedicated [gRPC-ingress] (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withExtraPathsMixin(extraPaths): { server+: { ingressGrpc+: { extraPaths+: if std.isArray(v=extraPaths) then extraPaths else [extraPaths] } } },
      // Additional ingress rules (default: `[]` (See [values.yaml]))
      withExtraRules(extraRules): { server+: { ingressGrpc+: { extraRules: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Additional ingress rules (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withExtraRulesMixin(extraRules): { server+: { ingressGrpc+: { extraRules+: if std.isArray(v=extraRules) then extraRules else [extraRules] } } },
      // Additional TLS configuration for dedicated [gRPC-ingress] (default: `[]` (See [values.yaml]))
      withExtraTls(extraTls): { server+: { ingressGrpc+: { extraTls: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // Additional TLS configuration for dedicated [gRPC-ingress] (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withExtraTlsMixin(extraTls): { server+: { ingressGrpc+: { extraTls+: if std.isArray(v=extraTls) then extraTls else [extraTls] } } },
      // Argo CD server hostname for dedicated [gRPC-ingress] (default: `""` (defaults to grpc.`server.ingress.hostname`))
      //
      // Default: `""`
      withHostname(hostname): { server+: { ingressGrpc+: { hostname: hostname } } },
      // Defines which ingress controller will implement the resource [gRPC-ingress]
      //
      // Default: `""`
      withIngressClassName(ingressClassName): { server+: { ingressGrpc+: { ingressClassName: ingressClassName } } },
      // Additional ingress labels for dedicated [gRPC-ingress]
      withLabels(labels): { server+: { ingressGrpc+: { labels: labels } } },
      // Additional ingress labels for dedicated [gRPC-ingress]
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { ingressGrpc+: { labels+: labels } } },
      // Argo CD server ingress path for dedicated [gRPC-ingress]
      //
      // Default: `"/"`
      withPath(path): { server+: { ingressGrpc+: { path: path } } },
      // Ingress path type for dedicated [gRPC-ingress]. One of `Exact`, `Prefix` or `ImplementationSpecific`
      //
      // Default: `"Prefix"`
      withPathType(pathType): { server+: { ingressGrpc+: { pathType: pathType } } },
      // Enable TLS configuration for the hostname defined at `server.ingressGrpc.hostname` TLS certificate will be retrieved from a TLS secret with name: `argocd-server-grpc-tls`
      //
      // Default: `false`
      withTls(tls): { server+: { ingressGrpc+: { tls: tls } } },
    },
    listenerset: {
      // allowedRoutes for the synthesized listener
      allowedRoutes: {
        namespaces: {
          // Default: `"Same"`
          withFrom(from): { server+: { listenerset+: { allowedRoutes+: { namespaces+: { from: from } } } } },
        },
        withNamespaces(namespaces): { server+: { listenerset+: { allowedRoutes+: { namespaces: namespaces } } } },
        // **Note:** This function merges passed data with existing values
        withNamespacesMixin(namespaces): { server+: { listenerset+: { allowedRoutes+: { namespaces+: namespaces } } } },
      },
      // Transforms each element using the function f.
      mapListeners(f): { server+: { listenerset+: { listeners: std.map(f, super.listeners) } } },
      // TLS configuration for the synthesized listener
      tls: {
        // Enable TLS on the synthesized listener
        //
        // Default: `true`
        withEnabled(enabled): { server+: { listenerset+: { tls+: { enabled: enabled } } } },
        // TLS termination mode
        //
        // Default: `"Terminate"`
        withMode(mode): { server+: { listenerset+: { tls+: { mode: mode } } } },
        // Secret name for TLS certificate. Defaults to `argocd-server-tls` when empty.
        //
        // Default: `""`
        withSecretName(secretName): { server+: { listenerset+: { tls+: { secretName: secretName } } } },
      },
      // allowedRoutes for the synthesized listener
      withAllowedRoutes(allowedRoutes): { server+: { listenerset+: { allowedRoutes: allowedRoutes } } },
      // allowedRoutes for the synthesized listener
      //
      // **Note:** This function merges passed data with existing values
      withAllowedRoutesMixin(allowedRoutes): { server+: { listenerset+: { allowedRoutes+: allowedRoutes } } },
      // Additional ListenerSet annotations
      withAnnotations(annotations): { server+: { listenerset+: { annotations: annotations } } },
      // Additional ListenerSet annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { listenerset+: { annotations+: annotations } } },
      // Enable ListenerSet resource for Argo CD server (Gateway API)
      //
      // Default: `false`
      withEnabled(enabled): { server+: { listenerset+: { enabled: enabled } } },
      // Hostname for the synthesized listener. Defaults to global.domain when empty.
      //
      // Default: `""`
      withHostname(hostname): { server+: { listenerset+: { hostname: hostname } } },
      // Additional ListenerSet labels
      withLabels(labels): { server+: { listenerset+: { labels: labels } } },
      // Additional ListenerSet labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { listenerset+: { labels+: labels } } },
      // Name of the synthesized listener. Also used as sectionName in auto-derived httproute parentRefs. When `listeners` is set, sectionName is only kept if one of the listeners has this name.
      //
      // Default: `"https"`
      withListenerName(listenerName): { server+: { listenerset+: { listenerName: listenerName } } },
      // Listeners to attach to the parent Gateway. When non-empty, used verbatim and all synthesized listener fields above are ignored. (default: `[]` (See [values.yaml]))
      withListeners(listeners): { server+: { listenerset+: { listeners: if std.isArray(v=listeners) then listeners else [listeners] } } },
      // Listeners to attach to the parent Gateway. When non-empty, used verbatim and all synthesized listener fields above are ignored. (default: `[]` (See [values.yaml]))
      //
      // **Note:** This function appends passed data to existing values
      withListenersMixin(listeners): { server+: { listenerset+: { listeners+: if std.isArray(v=listeners) then listeners else [listeners] } } },
      // Gateway API parentRef for the ListenerSet Must reference an existing Gateway. Unlike HTTPRoute, ListenerSet accepts exactly one parentRef. (default: `{}` (See [values.yaml]))
      withParentRef(parentRef): { server+: { listenerset+: { parentRef: parentRef } } },
      // Gateway API parentRef for the ListenerSet Must reference an existing Gateway. Unlike HTTPRoute, ListenerSet accepts exactly one parentRef. (default: `{}` (See [values.yaml]))
      //
      // **Note:** This function merges passed data with existing values
      withParentRefMixin(parentRef): { server+: { listenerset+: { parentRef+: parentRef } } },
      // Port for the synthesized listener
      //
      // Default: `443`
      withPort(port): { server+: { listenerset+: { port: port } } },
      // Protocol for the synthesized listener
      //
      // Default: `"HTTPS"`
      withProtocol(protocol): { server+: { listenerset+: { protocol: protocol } } },
      // TLS configuration for the synthesized listener
      withTls(tls): { server+: { listenerset+: { tls: tls } } },
      // TLS configuration for the synthesized listener
      //
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { server+: { listenerset+: { tls+: tls } } },
    },
    livenessProbe: {
      // Enable Kubernetes liveness probe for default backend
      //
      // Default: `true`
      withEnabled(enabled): { server+: { livenessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { server+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      // Http path to use for the liveness probe
      //
      // Default: `"/healthz?full=true"`
      withHttpPath(httpPath): { server+: { livenessProbe+: { httpPath: httpPath } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { server+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { server+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { server+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { server+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapEnv(f): { server+: { env: std.map(f, super.env) } },
    // Transforms each element using the function f.
    mapEnvFrom(f): { server+: { envFrom: std.map(f, super.envFrom) } },
    // Transforms each element using the function f.
    mapExtraArgs(f): { server+: { extraArgs: std.map(f, super.extraArgs) } },
    // Transforms each element using the function f.
    mapExtraContainers(f): { server+: { extraContainers: std.map(f, super.extraContainers) } },
    // Transforms each element using the function f.
    mapImagePullSecrets(f): { server+: { imagePullSecrets: std.map(f, super.imagePullSecrets) } },
    // Transforms each element using the function f.
    mapInitContainers(f): { server+: { initContainers: std.map(f, super.initContainers) } },
    // Transforms each element using the function f.
    mapTolerations(f): { server+: { tolerations: std.map(f, super.tolerations) } },
    // Transforms each element using the function f.
    mapTopologySpreadConstraints(f): { server+: { topologySpreadConstraints: std.map(f, super.topologySpreadConstraints) } },
    // Transforms each element using the function f.
    mapVolumeMounts(f): { server+: { volumeMounts: std.map(f, super.volumeMounts) } },
    // Transforms each element using the function f.
    mapVolumes(f): { server+: { volumes: std.map(f, super.volumes) } },
    metrics: {
      service: {
        // Metrics service annotations
        withAnnotations(annotations): { server+: { metrics+: { service+: { annotations: annotations } } } },
        // Metrics service annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { server+: { metrics+: { service+: { annotations+: annotations } } } },
        // Metrics service clusterIP. `None` makes a "headless service" (no virtual IP)
        //
        // Default: `""`
        withClusterIP(clusterIP): { server+: { metrics+: { service+: { clusterIP: clusterIP } } } },
        // Metrics service labels
        withLabels(labels): { server+: { metrics+: { service+: { labels: labels } } } },
        // Metrics service labels
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { server+: { metrics+: { service+: { labels+: labels } } } },
        // Metrics service port name
        //
        // Default: `"http-metrics"`
        withPortName(portName): { server+: { metrics+: { service+: { portName: portName } } } },
        // Metrics service port
        //
        // Default: `8083`
        withServicePort(servicePort): { server+: { metrics+: { service+: { servicePort: servicePort } } } },
        // Metrics service type
        //
        // Default: `"ClusterIP"`
        withType(type): { server+: { metrics+: { service+: { type: type } } } },
      },
      serviceMonitor: {
        // Transforms each element using the function f.
        mapMetricRelabelings(f): { server+: { metrics+: { serviceMonitor+: { metricRelabelings: std.map(f, super.metricRelabelings) } } } },
        // Transforms each element using the function f.
        mapRelabelings(f): { server+: { metrics+: { serviceMonitor+: { relabelings: std.map(f, super.relabelings) } } } },
        // Prometheus ServiceMonitor labels
        withAdditionalLabels(additionalLabels): { server+: { metrics+: { serviceMonitor+: { additionalLabels: additionalLabels } } } },
        // Prometheus ServiceMonitor labels
        //
        // **Note:** This function merges passed data with existing values
        withAdditionalLabelsMixin(additionalLabels): { server+: { metrics+: { serviceMonitor+: { additionalLabels+: additionalLabels } } } },
        // Prometheus ServiceMonitor annotations
        withAnnotations(annotations): { server+: { metrics+: { serviceMonitor+: { annotations: annotations } } } },
        // Prometheus ServiceMonitor annotations
        //
        // **Note:** This function merges passed data with existing values
        withAnnotationsMixin(annotations): { server+: { metrics+: { serviceMonitor+: { annotations+: annotations } } } },
        // Enable a prometheus ServiceMonitor
        //
        // Default: `false`
        withEnabled(enabled): { server+: { metrics+: { serviceMonitor+: { enabled: enabled } } } },
        // When true, honorLabels preserves the metric’s labels when they collide with the target’s labels.
        //
        // Default: `false`
        withHonorLabels(honorLabels): { server+: { metrics+: { serviceMonitor+: { honorLabels: honorLabels } } } },
        // Prometheus ServiceMonitor interval
        //
        // Default: `"30s"`
        withInterval(interval): { server+: { metrics+: { serviceMonitor+: { interval: interval } } } },
        // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
        withMetricRelabelings(metricRelabelings): { server+: { metrics+: { serviceMonitor+: { metricRelabelings: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus [MetricRelabelConfigs] to apply to samples before ingestion
        //
        // **Note:** This function appends passed data to existing values
        withMetricRelabelingsMixin(metricRelabelings): { server+: { metrics+: { serviceMonitor+: { metricRelabelings+: if std.isArray(v=metricRelabelings) then metricRelabelings else [metricRelabelings] } } } },
        // Prometheus ServiceMonitor namespace
        //
        // Default: `""`
        withNamespace(namespace): { server+: { metrics+: { serviceMonitor+: { namespace: namespace } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        withRelabelings(relabelings): { server+: { metrics+: { serviceMonitor+: { relabelings: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus [RelabelConfigs] to apply to samples before scraping
        //
        // **Note:** This function appends passed data to existing values
        withRelabelingsMixin(relabelings): { server+: { metrics+: { serviceMonitor+: { relabelings+: if std.isArray(v=relabelings) then relabelings else [relabelings] } } } },
        // Prometheus ServiceMonitor scheme
        //
        // Default: `""`
        withScheme(scheme): { server+: { metrics+: { serviceMonitor+: { scheme: scheme } } } },
        // Prometheus ServiceMonitor scrapeTimeout. If empty, Prometheus uses the global scrape timeout unless it is less than the target's scrape interval value in which the latter is used.
        //
        // Default: `""`
        withScrapeTimeout(scrapeTimeout): { server+: { metrics+: { serviceMonitor+: { scrapeTimeout: scrapeTimeout } } } },
        // Prometheus ServiceMonitor selector
        withSelector(selector): { server+: { metrics+: { serviceMonitor+: { selector: selector } } } },
        // Prometheus ServiceMonitor selector
        //
        // **Note:** This function merges passed data with existing values
        withSelectorMixin(selector): { server+: { metrics+: { serviceMonitor+: { selector+: selector } } } },
        // Prometheus ServiceMonitor tlsConfig
        withTlsConfig(tlsConfig): { server+: { metrics+: { serviceMonitor+: { tlsConfig: tlsConfig } } } },
        // Prometheus ServiceMonitor tlsConfig
        //
        // **Note:** This function merges passed data with existing values
        withTlsConfigMixin(tlsConfig): { server+: { metrics+: { serviceMonitor+: { tlsConfig+: tlsConfig } } } },
      },
      // Deploy metrics service
      //
      // Default: `false`
      withEnabled(enabled): { server+: { metrics+: { enabled: enabled } } },
      withService(service): { server+: { metrics+: { service: service } } },
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { server+: { metrics+: { service+: service } } },
      withServiceMonitor(serviceMonitor): { server+: { metrics+: { serviceMonitor: serviceMonitor } } },
      // **Note:** This function merges passed data with existing values
      withServiceMonitorMixin(serviceMonitor): { server+: { metrics+: { serviceMonitor+: serviceMonitor } } },
    },
    networkPolicy: {
      // Default network policy rules used by ArgoCD Server (default: `false` (defaults to global.networkPolicy.create))
      //
      // Default: `false`
      withCreate(create): { server+: { networkPolicy+: { create: create } } },
    },
    pdb: {
      // Annotations to be added to Argo CD server pdb
      withAnnotations(annotations): { server+: { pdb+: { annotations: annotations } } },
      // Annotations to be added to Argo CD server pdb
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { pdb+: { annotations+: annotations } } },
      // Deploy a [PodDisruptionBudget] for the Argo CD server
      //
      // Default: `false`
      withEnabled(enabled): { server+: { pdb+: { enabled: enabled } } },
      // Labels to be added to Argo CD server pdb
      withLabels(labels): { server+: { pdb+: { labels: labels } } },
      // Labels to be added to Argo CD server pdb
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { pdb+: { labels+: labels } } },
      // Number of pods that are unavailable after eviction as number or percentage (eg.: 50%). Has higher precedence over `server.pdb.minAvailable`
      //
      // Default: `""`
      withMaxUnavailable(maxUnavailable): { server+: { pdb+: { maxUnavailable: maxUnavailable } } },
      // Number of pods that are available after eviction as number or percentage (eg.: 50%) (default: `""` (defaults to 0 if not specified))
      //
      // Default: `""`
      withMinAvailable(minAvailable): { server+: { pdb+: { minAvailable: minAvailable } } },
      // Policy for evicting unhealthy (not ready) pods, either `IfHealthyBudget` or `AlwaysAllow` Defaults to `IfHealthyBudget` if not set
      //
      // Default: `""`
      withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { server+: { pdb+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } } },
    },
    readinessProbe: {
      // Enable Kubernetes readiness probe for default backend
      //
      // Default: `true`
      withEnabled(enabled): { server+: { readinessProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `3`
      withFailureThreshold(failureThreshold): { server+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      // Http path to use for the readiness probe
      //
      // Default: `"/healthz"`
      withHttpPath(httpPath): { server+: { readinessProbe+: { httpPath: httpPath } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { server+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { server+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { server+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { server+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    route: {
      // Openshift Route annotations
      withAnnotations(annotations): { server+: { route+: { annotations: annotations } } },
      // Openshift Route annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { route+: { annotations+: annotations } } },
      // Enable an OpenShift Route for the Argo CD server
      //
      // Default: `false`
      withEnabled(enabled): { server+: { route+: { enabled: enabled } } },
      // Hostname of OpenShift Route
      //
      // Default: `""`
      withHostname(hostname): { server+: { route+: { hostname: hostname } } },
      // Termination policy of Openshift Route
      //
      // Default: `"None"`
      withTerminationPolicy(terminationPolicy): { server+: { route+: { termination_policy: terminationPolicy } } },
      // Termination type of Openshift Route
      //
      // Default: `"passthrough"`
      withTerminationType(terminationType): { server+: { route+: { termination_type: terminationType } } },
    },
    service: {
      // Transforms each element using the function f.
      mapExternalIPs(f): { server+: { service+: { externalIPs: std.map(f, super.externalIPs) } } },
      // Transforms each element using the function f.
      mapLoadBalancerSourceRanges(f): { server+: { service+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } } },
      // Server service annotations
      withAnnotations(annotations): { server+: { service+: { annotations: annotations } } },
      // Server service annotations
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { service+: { annotations+: annotations } } },
      // Server service external IPs
      withExternalIPs(externalIPs): { server+: { service+: { externalIPs: if std.isArray(v=externalIPs) then externalIPs else [externalIPs] } } },
      // Server service external IPs
      //
      // **Note:** This function appends passed data to existing values
      withExternalIPsMixin(externalIPs): { server+: { service+: { externalIPs+: if std.isArray(v=externalIPs) then externalIPs else [externalIPs] } } },
      // Denotes if this Service desires to route external traffic to node-local or cluster-wide endpoints Ref: https://kubernetes.io/docs/tasks/access-application-cluster/create-external-load-balancer/#preserving-the-client-source-ip
      //
      // Default: `"Cluster"`
      withExternalTrafficPolicy(externalTrafficPolicy): { server+: { service+: { externalTrafficPolicy: externalTrafficPolicy } } },
      // Server service labels
      withLabels(labels): { server+: { service+: { labels: labels } } },
      // Server service labels
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { service+: { labels+: labels } } },
      // The class of the load balancer implementation
      //
      // Default: `""`
      withLoadBalancerClass(loadBalancerClass): { server+: { service+: { loadBalancerClass: loadBalancerClass } } },
      // LoadBalancer will get created with the IP specified in this field
      //
      // Default: `""`
      withLoadBalancerIP(loadBalancerIP): { server+: { service+: { loadBalancerIP: loadBalancerIP } } },
      // Source IP ranges to allow access to service from EKS Ref: https://repost.aws/knowledge-center/eks-cidr-ip-address-loadbalancer GKE Ref: https://cloud.google.com/kubernetes-engine/docs/concepts/network-overview#limit-connectivity-ext-lb
      withLoadBalancerSourceRanges(loadBalancerSourceRanges): { server+: { service+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Source IP ranges to allow access to service from EKS Ref: https://repost.aws/knowledge-center/eks-cidr-ip-address-loadbalancer GKE Ref: https://cloud.google.com/kubernetes-engine/docs/concepts/network-overview#limit-connectivity-ext-lb
      //
      // **Note:** This function appends passed data to existing values
      withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { server+: { service+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } } },
      // Server service http port for NodePort service type (only if `server.service.type` is set to "NodePort")
      //
      // Default: `30080`
      withNodePortHttp(nodePortHttp): { server+: { service+: { nodePortHttp: nodePortHttp } } },
      // (int) Server service http2 port for NodePort service type (only if `server.service.servicePortHttp2` is set and `server.service.type` is set to "NodePort") (default: `nil` (a random node port is assigned))
      withNodePortHttp2(nodePortHttp2): { server+: { service+: { nodePortHttp2: nodePortHttp2 } } },
      // Server service https port for NodePort service type (only if `server.service.type` is set to "NodePort")
      //
      // Default: `30443`
      withNodePortHttps(nodePortHttps): { server+: { service+: { nodePortHttps: nodePortHttps } } },
      // Server service http port
      //
      // Default: `80`
      withServicePortHttp(servicePortHttp): { server+: { service+: { servicePortHttp: servicePortHttp } } },
      // (int) Server service cleartext http2 (h2c) port, targeting the same container port as `servicePortHttp` (default: `nil` (disabled))
      withServicePortHttp2(servicePortHttp2): { server+: { service+: { servicePortHttp2: servicePortHttp2 } } },
      // Server service http2 port appProtocol, e.g. `kubernetes.io/h2c`. Implementations that select the protocol from the port name instead do not need it Ref: https://kubernetes.io/docs/concepts/services-networking/service/#application-protocol
      //
      // Default: `""`
      withServicePortHttp2AppProtocol(servicePortHttp2AppProtocol): { server+: { service+: { servicePortHttp2AppProtocol: servicePortHttp2AppProtocol } } },
      // Server service http2 port name, can be used to route traffic via istio
      //
      // Default: `"http2"`
      withServicePortHttp2Name(servicePortHttp2Name): { server+: { service+: { servicePortHttp2Name: servicePortHttp2Name } } },
      // Server service http port name, can be used to route traffic via istio
      //
      // Default: `"http"`
      withServicePortHttpName(servicePortHttpName): { server+: { service+: { servicePortHttpName: servicePortHttpName } } },
      // Server service https port
      //
      // Default: `443`
      withServicePortHttps(servicePortHttps): { server+: { service+: { servicePortHttps: servicePortHttps } } },
      // Server service https port appProtocol Ref: https://kubernetes.io/docs/concepts/services-networking/service/#application-protocol
      //
      // Default: `""`
      withServicePortHttpsAppProtocol(servicePortHttpsAppProtocol): { server+: { service+: { servicePortHttpsAppProtocol: servicePortHttpsAppProtocol } } },
      // Server service https port name, can be used to route traffic via istio
      //
      // Default: `"https"`
      withServicePortHttpsName(servicePortHttpsName): { server+: { service+: { servicePortHttpsName: servicePortHttpsName } } },
      // Used to maintain session affinity. Supports `ClientIP` and `None` Ref: https://kubernetes.io/docs/concepts/services-networking/service/#virtual-ips-and-service-proxies
      //
      // Default: `"None"`
      withSessionAffinity(sessionAffinity): { server+: { service+: { sessionAffinity: sessionAffinity } } },
      // Server service type
      //
      // Default: `"ClusterIP"`
      withType(type): { server+: { service+: { type: type } } },
    },
    serviceAccount: {
      // Annotations applied to created service account
      withAnnotations(annotations): { server+: { serviceAccount+: { annotations: annotations } } },
      // Annotations applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { serviceAccount+: { annotations+: annotations } } },
      // Automount API credentials for the Service Account
      //
      // Default: `true`
      withAutomountServiceAccountToken(automountServiceAccountToken): { server+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Create server service account
      //
      // Default: `true`
      withCreate(create): { server+: { serviceAccount+: { create: create } } },
      // Labels applied to created service account
      withLabels(labels): { server+: { serviceAccount+: { labels: labels } } },
      // Labels applied to created service account
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { serviceAccount+: { labels+: labels } } },
      // Server service account name
      //
      // Default: `"argocd-server"`
      withName(name): { server+: { serviceAccount+: { name: name } } },
    },
    startupProbe: {
      // Enable Kubernetes startup probe for Argo CD server
      //
      // Default: `false`
      withEnabled(enabled): { server+: { startupProbe+: { enabled: enabled } } },
      // Minimum consecutive failures for the [probe] to be considered failed after having succeeded
      //
      // Default: `20`
      withFailureThreshold(failureThreshold): { server+: { startupProbe+: { failureThreshold: failureThreshold } } },
      // Http path to use for the startup probe
      //
      // Default: `"/healthz"`
      withHttpPath(httpPath): { server+: { startupProbe+: { httpPath: httpPath } } },
      // Number of seconds after the container has started before [probe] is initiated
      //
      // Default: `10`
      withInitialDelaySeconds(initialDelaySeconds): { server+: { startupProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // How often (in seconds) to perform the [probe]
      //
      // Default: `10`
      withPeriodSeconds(periodSeconds): { server+: { startupProbe+: { periodSeconds: periodSeconds } } },
      // Minimum consecutive successes for the [probe] to be considered successful after having failed
      //
      // Default: `1`
      withSuccessThreshold(successThreshold): { server+: { startupProbe+: { successThreshold: successThreshold } } },
      // Number of seconds after which the [probe] times out
      //
      // Default: `1`
      withTimeoutSeconds(timeoutSeconds): { server+: { startupProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    vpa: {
      // Transforms each element using the function f.
      mapRecommenders(f): { server+: { vpa+: { recommenders: std.map(f, super.recommenders) } } },
      // Annotations to be added to Argo CD server vpa
      withAnnotations(annotations): { server+: { vpa+: { annotations: annotations } } },
      // Annotations to be added to Argo CD server vpa
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { server+: { vpa+: { annotations+: annotations } } },
      // Controls how VPA computes the recommended resources for Argo CD server container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      withContainerPolicy(containerPolicy): { server+: { vpa+: { containerPolicy: containerPolicy } } },
      // Controls how VPA computes the recommended resources for Argo CD server container Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/examples/hamster.yaml
      //
      // **Note:** This function merges passed data with existing values
      withContainerPolicyMixin(containerPolicy): { server+: { vpa+: { containerPolicy+: containerPolicy } } },
      // Deploy a [VerticalPodAutoscaler](https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically/) for the Argo CD server
      //
      // Default: `false`
      withEnabled(enabled): { server+: { vpa+: { enabled: enabled } } },
      // Labels to be added to Argo CD server vpa
      withLabels(labels): { server+: { vpa+: { labels: labels } } },
      // Labels to be added to Argo CD server vpa
      //
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { server+: { vpa+: { labels+: labels } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      withRecommenders(recommenders): { server+: { vpa+: { recommenders: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // The recommenders that will provide recommendations for vertical scaling. Only relevant if a named VPA recommender (e.g. one started with a custom recommender name) is in use; leave unset to use the cluster's default recommender Ref: https://github.com/kubernetes/autoscaler/blob/master/vertical-pod-autoscaler/docs/api.md#verticalpodautoscalerspec NOTE: specify only zero or one recommender as of VPA 1.7.1
      //
      // **Note:** This function appends passed data to existing values
      withRecommendersMixin(recommenders): { server+: { vpa+: { recommenders+: if std.isArray(v=recommenders) then recommenders else [recommenders] } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      withStartupBoost(startupBoost): { server+: { vpa+: { startupBoost: startupBoost } } },
      // Configures a startup resource boost for faster cold-start (application boot) resource allocation. NOTE: startupBoost is currently a GKE-specific extension to the VPA API and is only honored on GKE clusters; it is rendered only when set Ref: https://cloud.google.com/kubernetes-engine/docs/how-to/boost-application-startup
      //
      // **Note:** This function merges passed data with existing values
      withStartupBoostMixin(startupBoost): { server+: { vpa+: { startupBoost+: startupBoost } } },
      // One of the VPA operation modes Ref: https://kubernetes.io/docs/concepts/workloads/autoscaling/#scaling-workloads-vertically Note: Recreate update mode requires more than one replica unless the min-replicas VPA controller flag is overridden
      //
      // Default: `"Initial"`
      withUpdateMode(updateMode): { server+: { vpa+: { updateMode: updateMode } } },
    },
    // Assign custom [affinity] rules to the deployment (default: `{}` (defaults to global.affinity preset))
    withAffinity(affinity): { server+: { affinity: affinity } },
    // Assign custom [affinity] rules to the deployment (default: `{}` (defaults to global.affinity preset))
    //
    // **Note:** This function merges passed data with existing values
    withAffinityMixin(affinity): { server+: { affinity+: affinity } },
    // Automount API credentials for the Service Account into the pod.
    //
    // Default: `true`
    withAutomountServiceAccountToken(automountServiceAccountToken): { server+: { automountServiceAccountToken: automountServiceAccountToken } },
    withAutoscaling(autoscaling): { server+: { autoscaling: autoscaling } },
    // **Note:** This function merges passed data with existing values
    withAutoscalingMixin(autoscaling): { server+: { autoscaling+: autoscaling } },
    withBackendTLSPolicy(backendTLSPolicy): { server+: { backendTLSPolicy: backendTLSPolicy } },
    // **Note:** This function merges passed data with existing values
    withBackendTLSPolicyMixin(backendTLSPolicy): { server+: { backendTLSPolicy+: backendTLSPolicy } },
    withCertificate(certificate): { server+: { certificate: certificate } },
    // **Note:** This function merges passed data with existing values
    withCertificateMixin(certificate): { server+: { certificate+: certificate } },
    withCertificateSecret(certificateSecret): { server+: { certificateSecret: certificateSecret } },
    // **Note:** This function merges passed data with existing values
    withCertificateSecretMixin(certificateSecret): { server+: { certificateSecret+: certificateSecret } },
    withClusterRoleRules(clusterRoleRules): { server+: { clusterRoleRules: clusterRoleRules } },
    // **Note:** This function merges passed data with existing values
    withClusterRoleRulesMixin(clusterRoleRules): { server+: { clusterRoleRules+: clusterRoleRules } },
    withContainerPorts(containerPorts): { server+: { containerPorts: containerPorts } },
    // **Note:** This function merges passed data with existing values
    withContainerPortsMixin(containerPorts): { server+: { containerPorts+: containerPorts } },
    // Server container-level security context (default: See [values.yaml])
    withContainerSecurityContext(containerSecurityContext): { server+: { containerSecurityContext: containerSecurityContext } },
    // Server container-level security context (default: See [values.yaml])
    //
    // **Note:** This function merges passed data with existing values
    withContainerSecurityContextMixin(containerSecurityContext): { server+: { containerSecurityContext+: containerSecurityContext } },
    // Annotations to be added to server Deployment
    withDeploymentAnnotations(deploymentAnnotations): { server+: { deploymentAnnotations: deploymentAnnotations } },
    // Annotations to be added to server Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentAnnotationsMixin(deploymentAnnotations): { server+: { deploymentAnnotations+: deploymentAnnotations } },
    // Labels for the server Deployment
    withDeploymentLabels(deploymentLabels): { server+: { deploymentLabels: deploymentLabels } },
    // Labels for the server Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentLabelsMixin(deploymentLabels): { server+: { deploymentLabels+: deploymentLabels } },
    // Deployment strategy to be added to the server Deployment
    withDeploymentStrategy(deploymentStrategy): { server+: { deploymentStrategy: deploymentStrategy } },
    // Deployment strategy to be added to the server Deployment
    //
    // **Note:** This function merges passed data with existing values
    withDeploymentStrategyMixin(deploymentStrategy): { server+: { deploymentStrategy+: deploymentStrategy } },
    // [DNS configuration]
    withDnsConfig(dnsConfig): { server+: { dnsConfig: dnsConfig } },
    // [DNS configuration]
    //
    // **Note:** This function merges passed data with existing values
    withDnsConfigMixin(dnsConfig): { server+: { dnsConfig+: dnsConfig } },
    // Alternative DNS policy for Server pods
    //
    // Default: `"ClusterFirst"`
    withDnsPolicy(dnsPolicy): { server+: { dnsPolicy: dnsPolicy } },
    withEmptyDir(emptyDir): { server+: { emptyDir: emptyDir } },
    // **Note:** This function merges passed data with existing values
    withEmptyDirMixin(emptyDir): { server+: { emptyDir+: emptyDir } },
    // Enable Argo CD server. Set to `false` for an Argo CD Core installation (see [Argo CD Core](#argo-cd-core))
    //
    // Default: `true`
    withEnabled(enabled): { server+: { enabled: enabled } },
    // Environment variables to pass to Argo CD server
    withEnv(env): { server+: { env: if std.isArray(v=env) then env else [env] } },
    // envFrom to pass to Argo CD server (default: `[]` (See [values.yaml]))
    withEnvFrom(envFrom): { server+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // envFrom to pass to Argo CD server (default: `[]` (See [values.yaml]))
    //
    // **Note:** This function appends passed data to existing values
    withEnvFromMixin(envFrom): { server+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Environment variables to pass to Argo CD server
    //
    // **Note:** This function appends passed data to existing values
    withEnvMixin(env): { server+: { env+: if std.isArray(v=env) then env else [env] } },
    // Volume sources for `pluginsHome`, `tmp`, `extensions`. Unset entries use the component emptyDir settings.
    withExistingVolumes(existingVolumes): { server+: { existingVolumes: existingVolumes } },
    // Volume sources for `pluginsHome`, `tmp`, `extensions`. Unset entries use the component emptyDir settings.
    //
    // **Note:** This function merges passed data with existing values
    withExistingVolumesMixin(existingVolumes): { server+: { existingVolumes+: existingVolumes } },
    withExtensions(extensions): { server+: { extensions: extensions } },
    // **Note:** This function merges passed data with existing values
    withExtensionsMixin(extensions): { server+: { extensions+: extensions } },
    // Additional command line arguments to pass to Argo CD server
    withExtraArgs(extraArgs): { server+: { extraArgs: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional command line arguments to pass to Argo CD server
    //
    // **Note:** This function appends passed data to existing values
    withExtraArgsMixin(extraArgs): { server+: { extraArgs+: if std.isArray(v=extraArgs) then extraArgs else [extraArgs] } },
    // Additional containers to be added to the server pod Note: Supports use of custom Helm templates
    withExtraContainers(extraContainers): { server+: { extraContainers: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    // Additional containers to be added to the server pod Note: Supports use of custom Helm templates
    //
    // **Note:** This function appends passed data to existing values
    withExtraContainersMixin(extraContainers): { server+: { extraContainers+: if std.isArray(v=extraContainers) then extraContainers else [extraContainers] } },
    withGrpcroute(grpcroute): { server+: { grpcroute: grpcroute } },
    // **Note:** This function merges passed data with existing values
    withGrpcrouteMixin(grpcroute): { server+: { grpcroute+: grpcroute } },
    // Host Network for Server pods
    //
    // Default: `false`
    withHostNetwork(hostNetwork): { server+: { hostNetwork: hostNetwork } },
    withHttproute(httproute): { server+: { httproute: httproute } },
    // **Note:** This function merges passed data with existing values
    withHttprouteMixin(httproute): { server+: { httproute+: httproute } },
    withImage(image): { server+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { server+: { image+: image } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    withImagePullSecrets(imagePullSecrets): { server+: { imagePullSecrets: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    // Secrets with credentials to pull images from a private registry (default: `[]` (defaults to global.imagePullSecrets))
    //
    // **Note:** This function appends passed data to existing values
    withImagePullSecretsMixin(imagePullSecrets): { server+: { imagePullSecrets+: if std.isArray(v=imagePullSecrets) then imagePullSecrets else [imagePullSecrets] } },
    withIngress(ingress): { server+: { ingress: ingress } },
    withIngressGrpc(ingressGrpc): { server+: { ingressGrpc: ingressGrpc } },
    // **Note:** This function merges passed data with existing values
    withIngressGrpcMixin(ingressGrpc): { server+: { ingressGrpc+: ingressGrpc } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { server+: { ingress+: ingress } },
    // Init containers to add to the server pod If your target Kubernetes cluster(s) require a custom credential (exec) plugin you could use this (and the same in the application controller pod) to provide such executable Ref: https://kubernetes.io/docs/reference/access-authn-authz/authentication/#client-go-credential-plugins
    withInitContainers(initContainers): { server+: { initContainers: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Init containers to add to the server pod If your target Kubernetes cluster(s) require a custom credential (exec) plugin you could use this (and the same in the application controller pod) to provide such executable Ref: https://kubernetes.io/docs/reference/access-authn-authz/authentication/#client-go-credential-plugins
    //
    // **Note:** This function appends passed data to existing values
    withInitContainersMixin(initContainers): { server+: { initContainers+: if std.isArray(v=initContainers) then initContainers else [initContainers] } },
    // Specify postStart and preStop lifecycle hooks for your argo-cd-server container
    withLifecycle(lifecycle): { server+: { lifecycle: lifecycle } },
    // Specify postStart and preStop lifecycle hooks for your argo-cd-server container
    //
    // **Note:** This function merges passed data with existing values
    withLifecycleMixin(lifecycle): { server+: { lifecycle+: lifecycle } },
    withListenerset(listenerset): { server+: { listenerset: listenerset } },
    // **Note:** This function merges passed data with existing values
    withListenersetMixin(listenerset): { server+: { listenerset+: listenerset } },
    withLivenessProbe(livenessProbe): { server+: { livenessProbe: livenessProbe } },
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { server+: { livenessProbe+: livenessProbe } },
    withMetrics(metrics): { server+: { metrics: metrics } },
    // **Note:** This function merges passed data with existing values
    withMetricsMixin(metrics): { server+: { metrics+: metrics } },
    // Argo CD server name
    //
    // Default: `"server"`
    withName(name): { server+: { name: name } },
    withNetworkPolicy(networkPolicy): { server+: { networkPolicy: networkPolicy } },
    // **Note:** This function merges passed data with existing values
    withNetworkPolicyMixin(networkPolicy): { server+: { networkPolicy+: networkPolicy } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    withNodeSelector(nodeSelector): { server+: { nodeSelector: nodeSelector } },
    // [Node selector] (default: `{}` (defaults to global.nodeSelector))
    //
    // **Note:** This function merges passed data with existing values
    withNodeSelectorMixin(nodeSelector): { server+: { nodeSelector+: nodeSelector } },
    withPdb(pdb): { server+: { pdb: pdb } },
    // **Note:** This function merges passed data with existing values
    withPdbMixin(pdb): { server+: { pdb+: pdb } },
    // Annotations to be added to server pods
    withPodAnnotations(podAnnotations): { server+: { podAnnotations: podAnnotations } },
    // Annotations to be added to server pods
    //
    // **Note:** This function merges passed data with existing values
    withPodAnnotationsMixin(podAnnotations): { server+: { podAnnotations+: podAnnotations } },
    // Labels to be added to server pods
    withPodLabels(podLabels): { server+: { podLabels: podLabels } },
    // Labels to be added to server pods
    //
    // **Note:** This function merges passed data with existing values
    withPodLabelsMixin(podLabels): { server+: { podLabels+: podLabels } },
    // Priority class for the Argo CD server pods (default: `""` (defaults to global.priorityClassName))
    //
    // Default: `""`
    withPriorityClassName(priorityClassName): { server+: { priorityClassName: priorityClassName } },
    withReadinessProbe(readinessProbe): { server+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { server+: { readinessProbe+: readinessProbe } },
    // The number of server pods to run
    //
    // Default: `1`
    withReplicas(replicas): { server+: { replicas: replicas } },
    // Resource limits and requests for the Argo CD server
    withResources(resources): { server+: { resources: resources } },
    // Resource limits and requests for the Argo CD server
    //
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { server+: { resources+: resources } },
    withRoute(route): { server+: { route: route } },
    // **Note:** This function merges passed data with existing values
    withRouteMixin(route): { server+: { route+: route } },
    // Runtime class name for the Argo CD server (default: `""` (defaults to global.runtimeClassName))
    //
    // Default: `""`
    withRuntimeClassName(runtimeClassName): { server+: { runtimeClassName: runtimeClassName } },
    withService(service): { server+: { service: service } },
    withServiceAccount(serviceAccount): { server+: { serviceAccount: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { server+: { serviceAccount+: serviceAccount } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { server+: { service+: service } },
    withStartupProbe(startupProbe): { server+: { startupProbe: startupProbe } },
    // **Note:** This function merges passed data with existing values
    withStartupProbeMixin(startupProbe): { server+: { startupProbe+: startupProbe } },
    // terminationGracePeriodSeconds for container lifecycle hook
    //
    // Default: `30`
    withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { server+: { terminationGracePeriodSeconds: terminationGracePeriodSeconds } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    withTolerations(tolerations): { server+: { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // [Tolerations] for use with node taints (default: `[]` (defaults to global.tolerations))
    //
    // **Note:** This function appends passed data to existing values
    withTolerationsMixin(tolerations): { server+: { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] } },
    // Assign custom [TopologySpreadConstraints] rules to the Argo CD server (default: `[]` (defaults to global.topologySpreadConstraints))
    withTopologySpreadConstraints(topologySpreadConstraints): { server+: { topologySpreadConstraints: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Assign custom [TopologySpreadConstraints] rules to the Argo CD server (default: `[]` (defaults to global.topologySpreadConstraints))
    //
    // **Note:** This function appends passed data to existing values
    withTopologySpreadConstraintsMixin(topologySpreadConstraints): { server+: { topologySpreadConstraints+: if std.isArray(v=topologySpreadConstraints) then topologySpreadConstraints else [topologySpreadConstraints] } },
    // Additional volumeMounts to the server main container
    withVolumeMounts(volumeMounts): { server+: { volumeMounts: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumeMounts to the server main container
    //
    // **Note:** This function appends passed data to existing values
    withVolumeMountsMixin(volumeMounts): { server+: { volumeMounts+: if std.isArray(v=volumeMounts) then volumeMounts else [volumeMounts] } },
    // Additional volumes to the server pod
    withVolumes(volumes): { server+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } },
    // Additional volumes to the server pod
    //
    // **Note:** This function appends passed data to existing values
    withVolumesMixin(volumes): { server+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } },
    withVpa(vpa): { server+: { vpa: vpa } },
    // **Note:** This function merges passed data with existing values
    withVpaMixin(vpa): { server+: { vpa+: vpa } },
  },
  withApiVersionOverrides(apiVersionOverrides): { apiVersionOverrides: apiVersionOverrides },
  // **Note:** This function merges passed data with existing values
  withApiVersionOverridesMixin(apiVersionOverrides): { apiVersionOverrides+: apiVersionOverrides },
  withApplicationSet(applicationSet): { applicationSet: applicationSet },
  // **Note:** This function merges passed data with existing values
  withApplicationSetMixin(applicationSet): { applicationSet+: applicationSet },
  withCommitServer(commitServer): { commitServer: commitServer },
  // **Note:** This function merges passed data with existing values
  withCommitServerMixin(commitServer): { commitServer+: commitServer },
  withConfigs(configs): { configs: configs },
  // **Note:** This function merges passed data with existing values
  withConfigsMixin(configs): { configs+: configs },
  withController(controller): { controller: controller },
  // **Note:** This function merges passed data with existing values
  withControllerMixin(controller): { controller+: controller },
  withCrds(crds): { crds: crds },
  // **Note:** This function merges passed data with existing values
  withCrdsMixin(crds): { crds+: crds },
  // Create aggregated roles that extend existing cluster roles to interact with argo-cd resources Ref: https://kubernetes.io/docs/reference/access-authn-authz/rbac/#aggregated-clusterroles
  //
  // Default: `false`
  withCreateAggregateRoles(createAggregateRoles): { createAggregateRoles: createAggregateRoles },
  // Create cluster roles for cluster-wide installation. Used when you manage applications in the same cluster where Argo CD runs
  //
  // Default: `true`
  withCreateClusterRoles(createClusterRoles): { createClusterRoles: createClusterRoles },
  withDex(dex): { dex: dex },
  // **Note:** This function merges passed data with existing values
  withDexMixin(dex): { dex+: dex },
  withExternalRedis(externalRedis): { externalRedis: externalRedis },
  // **Note:** This function merges passed data with existing values
  withExternalRedisMixin(externalRedis): { externalRedis+: externalRedis },
  // (list) Extra K8s manifests to deploy, as a list or a map. A map can be split over several values files, because Helm merges maps but replaces lists. (default: `[]`)
  withExtraObjects(extraObjects): { extraObjects: extraObjects },
  // String to fully override `"argo-cd.fullname"`
  //
  // Default: `""`
  withFullnameOverride(fullnameOverride): { fullnameOverride: fullnameOverride },
  withGlobal(global): { global: global },
  // **Note:** This function merges passed data with existing values
  withGlobalMixin(global): { global+: global },
  // Override the Kubernetes version, which is used to evaluate certain manifests
  //
  // Default: `""`
  withKubeVersionOverride(kubeVersionOverride): { kubeVersionOverride: kubeVersionOverride },
  // Provide a name in place of `argocd`
  //
  // Default: `"argocd"`
  withNameOverride(nameOverride): { nameOverride: nameOverride },
  // Override the namespace (default: `.Release.Namespace`)
  //
  // Default: `""`
  withNamespaceOverride(namespaceOverride): { namespaceOverride: namespaceOverride },
  withNotifications(notifications): { notifications: notifications },
  // **Note:** This function merges passed data with existing values
  withNotificationsMixin(notifications): { notifications+: notifications },
  withOpenshift(openshift): { openshift: openshift },
  // **Note:** This function merges passed data with existing values
  withOpenshiftMixin(openshift): { openshift+: openshift },
  withRedis(redis): { redis: redis },
  withRedisHa(redisHa): { 'redis-ha': redisHa },
  // **Note:** This function merges passed data with existing values
  withRedisHaMixin(redisHa): { 'redis-ha'+: redisHa },
  // **Note:** This function merges passed data with existing values
  withRedisMixin(redis): { redis+: redis },
  withRedisSecretInit(redisSecretInit): { redisSecretInit: redisSecretInit },
  // **Note:** This function merges passed data with existing values
  withRedisSecretInitMixin(redisSecretInit): { redisSecretInit+: redisSecretInit },
  withRepoServer(repoServer): { repoServer: repoServer },
  // **Note:** This function merges passed data with existing values
  withRepoServerMixin(repoServer): { repoServer+: repoServer },
  withServer(server): { server: server },
  // **Note:** This function merges passed data with existing values
  withServerMixin(server): { server+: server },
}
