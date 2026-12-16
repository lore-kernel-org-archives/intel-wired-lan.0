Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47721606A31D
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 23:52:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=IOdA3Fil;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QZv8jbNU
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 21AA840F85;
	Wed, 16 Dec 2026 23:52:21 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rEciB8GjNFBP; Wed, 16 Dec 2026 23:52:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1BF0E40C41
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797465139;
	b=Rxj8hwtJaxfhl3SRJ6OZpb9q3JKTfyQGdh2UePzYFEZO7elKZBo5bqP8dNSR8zZa52GK
	 FiHAAgYPmyxF94W5H8aPHGqrMSc7Rt83jGdxy/i8jGA+XiFoDbs46s5k6KVGKS6J4mRTK
	 bzPWj76PFO/QvzenPdDhWkOZ7PJ/6x7/G5Z/Ug0krdKGaeCurKXVaWmbmxu65tnyIMLqP
	 LzQ+9CMPMNRmzH0Sz+hGgayilZXHpkynntrczdyTfE0wzjY82edr/L+tpU6bYDZtNNqQ4
	 XOxAZ9RqU0vnb9xBXSe3jSdsjlcMDj2J5o6AVfJtF9ztvMVvnH6KOLLoHEioqC8AWtA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797465139;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=rRjN4hd+TMpGV7umr1Vfxh6i8ZonuL21Zdgv5nCDh8A=;
	b=QZezLYf6LTVA4tpgGAIg4xAZzD6UnzbJ4RkCNkBLn2He+ZgHz8MMtRrljlLwErg6O+IW
	 PnCYicbpxQSzGMLiAOK/b8fDbYqySOeH/5yITMMFso/taoFhng/EyNS/M4AHbpRHPYr6w
	 FjEIluHyobDZTcZ56N9+ol73+mcjeVN2rY9t1bb+HtK2MqXZs/1/FfRb2KgzYf4b0Fipz
	 tjJIfSbnaCWknWhPMEutG2fo9qTK+wPjFcNAXKA3omJJYnVhv6yZXv2rVDHmW6rK1Cpqa
	 63in6+sri2u7PuR/JA+XodfSRsRPa8TRroOn4+fl1tayiTNlvMBLYjzvgiJmdbv6+ig==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=QZv8jbNU;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797465139;
	bh=rRjN4hd+TMpGV7umr1Vfxh6i8ZonuL21Zdgv5nCDh8A=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=IOdA3FilYZwS0prJECMiQvGRzNxEnZL7Sw/iSmdnR/Rf+TC3Y0Ihpop/SKGc3VLiu
	 uUR2Bm0ikjeE/DSxfAZxukweCAWVNbpEFxPKamoSdhIHblEP+DfvoV55NxVrZWPZsi
	 SNlNzu9MPDaucUuNLTOqLAx31NrE1OoeQXXbYTUkKGCnuFCALrXs8ETP9J56ruBiHu
	 /A3HFlNLNQNbRl8On1Up6LcxATtDfe82InJOw+Jh0tN2t0/R1mxsxfSfbdXrqL8DGR
	 RIJUvjWTvaoQed0hbRk4Y8AvYHlmBywlN1apNfNl2gmphYzr+tGG5I2N4Hl8jNvoc1
	 oQW4qyjsVV7lw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1BF0E40C41;
	Wed, 16 Dec 2026 23:52:19 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id BC61B1836
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 23:52:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A203A40C41
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 23:52:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BX6RzuXNd91b for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 23:52:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 4E0E340C39
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:1004:224b::6a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:1004:224b::6a; helo=mta0.migadu.com;
 envelope-from=vadim.fedorenko@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=QZv8jbNU
Received: from mta0.migadu.com (out-106.mta0.migadu.com
 [IPv6:2001:41d0:1004:224b::6a])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 4E0E340C39
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 23:52:12 +0000 (UTC)
X-Envelope-To: intel-wired-lan@lists.osuosl.org
DKIM-Signature: a=rsa-sha256; bh=7QewK+w5t5q4XMtJ21Ajy8kCgY9h72mOmyg1tloCCvU=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797465128; v=1; x=1798069928;
 b=QZv8jbNUghnHMmr3d5xFGfrSzrgb54LF9agfG+JKuRVAQnL0GaJqQJ15qQU+g2Lf6seYZzEL
 PWcdMvxOTcvK+w/l/rWgtBUbXRfWcIbgD/DYrfckfd0xtH97Lpta8XQtA9E7tyeIbdR3gGqavxV
 r3HPrbceb6rzcfoCrziGDF1M=
X-Envelope-To: intel-wired-lan@lists.osuosl.org
Received: by smtp.migadu.com with ESMTPS id c6400c9a41770473;
 Wed, 16 Dec 2026 23:52:08 +0000
X-Mizu-Trace-ID: c6400c9a41770473
X-Migadu-Flow: FLOW_OUT
From: Vadim Fedorenko <vadim.fedorenko@linux.dev>
To: Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>, Jakub Kicinski <kuba@kernel.org>
Cc: Jiri Pirko <jiri@resnulli.us>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Eric Dumazet <edumazet@kernel.org>, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org,
 Vadim Fedorenko <vadim.fedorenko@linux.dev>
Subject: [PATCH net-next] ice: make devlink param to configure misc ITR
Date: Wed, 16 Dec 2026 23:52:04 +0000
Message-ID: <20261216235204.2366330-1-vadim.fedorenko@linux.dev>
X-Mailer: git-send-email 2.52.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-BeenThere: intel-wired-lan@osuosl.org
X-Mailman-Version: 2.1.30
Precedence: list
List-Id: Intel Wired Ethernet Linux Kernel Driver Development
 <intel-wired-lan.osuosl.org>
List-Archive: <http://lists.osuosl.org/pipermail/intel-wired-lan/>
List-Post: <mailto:intel-wired-lan@osuosl.org>
List-Help: <mailto:intel-wired-lan-request@osuosl.org?subject=help>
List-Subscribe: <https://lists.osuosl.org/mailman/listinfo/intel-wired-lan>,
 <mailto:intel-wired-lan-request@osuosl.org?subject=subscribe>
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

ICE driver processes Tx hardware timestamps in the misc hardirq.
At 124us the hardware holds ready timestamps long enough to cap
the Tx timestamp rate on high pps rates. Make the rate configurable
through devlink param with the range of 24 to 124 us keeping 124 us
as default. The low limit of 24 us was figured during extensive tests
and lower values showed no improvements.

Signed-off-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
---
 Documentation/networking/devlink/ice.rst      |  3 +
 .../net/ethernet/intel/ice/devlink/devlink.c  | 65 +++++++++++++++++++
 drivers/net/ethernet/intel/ice/ice_txrx.h     |  1 +
 3 files changed, 69 insertions(+)

diff --git a/Documentation/networking/devlink/ice.rst b/Documentation/networking/devlink/ice.rst
index 792e9f8c846a..4b1af6647add 100644
--- a/Documentation/networking/devlink/ice.rst
+++ b/Documentation/networking/devlink/ice.rst
@@ -79,6 +79,9 @@ Parameters
      - Set the min MSI-X that will be used by the PF. This value inform how many
        MSI-X will be allocated statically. The range is from 2 to value set
        in msix_vec_per_pf_max.
+   * - ``misc_interrupt_rate``
+     - runtime
+     - Set the misc interrupt rate.  The range is from 24 to 124 us
 
 .. list-table:: Driver specific parameters implemented
     :widths: 5 5 90
diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
index 5a69f0f8a7bc..141cb317c15e 100644
--- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
+++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
@@ -1639,10 +1639,57 @@ static int ice_devlink_enable_rdma_validate(struct devlink *devlink, u32 id,
 	return 0;
 }
 
+static int ice_devlink_misc_irq_rate_get(struct devlink *devlink, u32 id,
+					 struct devlink_param_gset_ctx *ctx,
+					 struct netlink_ext_ack *extack)
+{
+	struct ice_pf *pf = devlink_priv(devlink);
+	struct ice_hw *hw = &pf->hw;
+
+	ctx->val.vu8 = rd32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index));
+	ctx->val.vu8 <<= ICE_ITR_GRAN_S;
+
+	return 0;
+}
+
+static int ice_devlink_misc_irq_rate_set(struct devlink *devlink, u32 id,
+					 struct devlink_param_gset_ctx *ctx,
+					 struct netlink_ext_ack *extack)
+{
+	struct ice_pf *pf = devlink_priv(devlink);
+	struct ice_hw *hw = &pf->hw;
+
+	wr32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index),
+	     ITR_REG_ALIGN(ctx->val.vu8) >> ICE_ITR_GRAN_S);
+
+	return 0;
+}
+
+static int
+ice_devlink_misc_irq_rate_validate(struct devlink *devlink, u32 id,
+				   union devlink_param_value *val,
+				   struct netlink_ext_ack *extack)
+{
+	if (val->vu8 & ICE_ITR_GRAN_S) {
+		NL_SET_ERR_MSG_FMT_MOD(extack,
+				       "ITR granularity is always %ld us",
+				       ICE_ITR_GRAN_US);
+		return -EINVAL;
+	}
+	if (val->vu8 < ICE_ITR_40K || val->vu8 > ICE_ITR_8K) {
+		NL_SET_ERR_MSG_FMT_MOD(extack,
+				       "ITR is between %d and %d us",
+				       ICE_ITR_40K, ICE_ITR_8K);
+		return -EINVAL;
+	}
+	return 0;
+}
+
 enum ice_param_id {
 	ICE_DEVLINK_PARAM_ID_BASE = DEVLINK_PARAM_GENERIC_ID_MAX,
 	ICE_DEVLINK_PARAM_ID_TX_SCHED_LAYERS,
 	ICE_DEVLINK_PARAM_ID_LOCAL_FWD,
+	ICE_DEVLINK_PARAM_ID_MISC_IRQ_RATE,
 };
 
 static const struct devlink_param ice_dvl_rdma_params[] = {
@@ -1683,6 +1730,16 @@ static const struct devlink_param ice_dvl_sched_params[] = {
 			     ice_devlink_local_fwd_validate),
 };
 
+static const struct devlink_param ice_dvl_misc_irq_rate_params[] = {
+	DEVLINK_PARAM_DRIVER(ICE_DEVLINK_PARAM_ID_MISC_IRQ_RATE,
+			     "misc_interrupt_rate",
+			     DEVLINK_PARAM_TYPE_U8,
+			     BIT(DEVLINK_PARAM_CMODE_RUNTIME),
+			     ice_devlink_misc_irq_rate_get,
+			     ice_devlink_misc_irq_rate_set,
+			     ice_devlink_misc_irq_rate_validate),
+};
+
 static void ice_devlink_free(void *devlink_ptr)
 {
 	devlink_free((struct devlink *)devlink_ptr);
@@ -1797,6 +1854,11 @@ int ice_devlink_register_params(struct ice_pf *pf)
 	if (status)
 		goto unregister_msix_params;
 
+	status = devl_params_register(devlink, ice_dvl_misc_irq_rate_params,
+				      ARRAY_SIZE(ice_dvl_misc_irq_rate_params));
+	if (status)
+		goto unregister_sched_params;
+
 	value.vu32 = pf->msix.max;
 	devl_param_driverinit_value_set(devlink,
 					DEVLINK_PARAM_GENERIC_ID_MSIX_VEC_PER_PF_MAX,
@@ -1813,6 +1875,9 @@ int ice_devlink_register_params(struct ice_pf *pf)
 
 	return 0;
 
+unregister_sched_params:
+	devl_params_unregister(devlink, ice_dvl_sched_params,
+			       ARRAY_SIZE(ice_dvl_sched_params));
 unregister_msix_params:
 	devl_params_unregister(devlink, ice_dvl_msix_params,
 			       ARRAY_SIZE(ice_dvl_msix_params));
diff --git a/drivers/net/ethernet/intel/ice/ice_txrx.h b/drivers/net/ethernet/intel/ice/ice_txrx.h
index 5e517f219379..9d54b69d76d7 100644
--- a/drivers/net/ethernet/intel/ice/ice_txrx.h
+++ b/drivers/net/ethernet/intel/ice/ice_txrx.h
@@ -230,6 +230,7 @@ struct ice_pkt_ctx {
 #define ICE_TX_ITR	ICE_IDX_ITR1
 #define ICE_ITR_8K	124
 #define ICE_ITR_20K	50
+#define ICE_ITR_40K	24
 #define ICE_ITR_MAX	8160 /* 0x1FE0 */
 #define ICE_DFLT_TX_ITR	ICE_ITR_20K
 #define ICE_DFLT_RX_ITR	ICE_ITR_20K
-- 
2.52.0

