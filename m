Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5432606A32E
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 14:49:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=SfFjA6Zf;
	dkim=fail reason="signature verification failed" (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=ZaqtOAL6
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 81E4A82333;
	Fri, 18 Dec 2026 14:49:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id V8QPANsdvlnp; Fri, 18 Dec 2026 14:49:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1FA5182335
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797605343;
	b=kt9iVnAF4takeL3vLq9rB7R1/2CZqVoBy8U/UWx4rvNc259jwcJBYu6YnUzaHjoNwhBC
	 man+ZWt6Vn6w8MxoUcnlg8biK5Ua11pJNq34r1V41HB88DEOfEuILkBl6A4+Rhh+rBD+8
	 SzLFXmD57ZI0SraNKpdBJz7MLU5zN/eRU/BI3UM6f34JGWw1JH1EFIcK1+d8kbhC/4X3w
	 IRfd58Gw0S94vQMtnLWbyZOX5m9WyAFbDJiAjxK75CVRGWZbHheYw/1wozXZknZp723UC
	 xoS0J7we3Bq8SqygNknHW8pj2P2AWuSTlqe+xPVgzISPNI9THvuW8RF1vd7nsWy1iDQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797605343;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:X-Envelope-To:
	 DKIM-Signature:X-Envelope-To:Received:X-Mizu-Trace-ID:X-Migadu-Flow:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=9C5g1/heO1u68RLqTok/d2zEQQfgknuDA+bTl4UFAyM=;
	b=WXEg3KxBcSrPcpvqeDe1Lemeea/1c7jsupqs+mYs/bMzIl2RvK7qEgWcvWDyttwKJAnL
	 5FCVqtyVhn7BlBXFJM9r517KTx/T8irqadQj+yrof0xyA55loY/POmVHpIoZgmvPdZgi0
	 bvCkaR1IZe6KGXLc6yqtZpVhRlORWVsom/rh4tem25bWZw41JknHcWglkBPJIVXh+mdgh
	 00cbHj+R+nTsZpza/qEWasOGBWSAAoOAM27bW4ZmftQhtID4E+FOLr8tgxAT22dRldatr
	 RGLgGh7jwNGiyAXi39AxjSFiH7e0/ou+W08OKSNJCwdBEri5tqDZ/K6qO22nPqYwIQg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797605343;
	bh=9C5g1/heO1u68RLqTok/d2zEQQfgknuDA+bTl4UFAyM=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=SfFjA6ZfLVv3hH2bZjdN7eJ9HtwUPwMYJQxchCk93XXBhY2asccAfzOowkCC2S/2A
	 VnXOfASkOh26VzCFPuO8GyGCX3TzCRyfFSuQLv7MafiMGt+9gCP1Rt1c5pBPE60I+X
	 ibkgLawHwchrZ3756atahBQES9RswdqsKtWwLwBjR+8VnAJaHt3m2566aCJOvLEAkV
	 xp/DHZx/vf+JmoiVcHpaqB4S1pJY3qy4D7Ph6FgOkJYP/CjZTeG6bdN3hM10DBcnDv
	 WpY9wq+midb/rgGuUg/LXJSWEtmET4cgiSY3Fn3vkNEcbXGkXkFu2GQYImwq94mWbC
	 JKKq1TiaoXt3w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1FA5182335;
	Fri, 18 Dec 2026 14:49:03 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 49419169
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:49:02 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 2FDB4607D4
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:49:02 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RCjbIgaMnYjI for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 14:49:01 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org D86AA606D6
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:41d0:203:375::6a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:41d0:203:375::6a; helo=mta1.migadu.com;
 envelope-from=vadim.fedorenko@linux.dev; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp3.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256
 header.s=key1 header.b=ZaqtOAL6
Received: from mta1.migadu.com (out-106.mta1.migadu.com
 [IPv6:2001:41d0:203:375::6a])
 by smtp3.osuosl.org (Postfix) with ESMTPS id D86AA606D6
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 14:48:58 +0000 (UTC)
X-Envelope-To: intel-wired-lan@lists.osuosl.org
DKIM-Signature: a=rsa-sha256; bh=aFD9FFTAaUVX94SHQe8Kjxx9PIeaihyg7UeC6I2N7D8=; 
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797605336; v=1; x=1798210136;
 b=ZaqtOAL6fT27+DkRn00KijrOM/u12IM+D3S/Wg/6yvNFLIYkA3Gl34xGthNctpeX8r8O3PHu
 RjlwYoioZd9mt7oqJ0P0CN4Iwf4QgAKseLHZoLHG8bdndwma0kyBnsde6oFNVj3yYXE3WaVB1VN
 lpX1NP2c4xw2d7THIunRJx4E=
X-Envelope-To: intel-wired-lan@lists.osuosl.org
Received: by smtp.migadu.com with ESMTPS id 752be919877b1e14;
 Fri, 18 Dec 2026 14:48:56 +0000
X-Mizu-Trace-ID: 752be919877b1e14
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
Subject: [PATCH net-next v2] ice: make devlink param to configure misc ITR
Date: Fri, 18 Dec 2026 14:48:46 +0000
Message-ID: <20261218144846.3040308-1-vadim.fedorenko@linux.dev>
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
Even at 50us the hardware holds ready timestamps long enough to cap
the Tx timestamp rate on high pps rates. Make the rate configurable
through devlink param with the range of 24 to 124 us keeping 50 us
as default. The low limit of 24 us was figured during extensive tests
and lower values showed no improvements.

Acked-by: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Signed-off-by: Vadim Fedorenko <vadim.fedorenko@linux.dev>
---
 Documentation/networking/devlink/ice.rst      |  3 +
 .../net/ethernet/intel/ice/devlink/devlink.c  | 96 ++++++++++++++++++-
 drivers/net/ethernet/intel/ice/ice_txrx.h     |  1 +
 3 files changed, 99 insertions(+), 1 deletion(-)

diff --git a/Documentation/networking/devlink/ice.rst b/Documentation/networking/devlink/ice.rst
index 792e9f8c846a..e2294a6740fe 100644
--- a/Documentation/networking/devlink/ice.rst
+++ b/Documentation/networking/devlink/ice.rst
@@ -104,6 +104,9 @@ Parameters
         one port capacity at cost of the another. User needs to disable
         local forwarding on one of the ports in order have increased capacity
         on the ``prioritized`` port.
+   * - ``misc_interrupt_rate``
+     - runtime
+     - Set the misc interrupt rate.  The range is from 24 to 124 us
 
 Info versions
 =============
diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
index 5a69f0f8a7bc..c556c474fbb1 100644
--- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
+++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
@@ -1639,10 +1639,84 @@ static int ice_devlink_enable_rdma_validate(struct devlink *devlink, u32 id,
 	return 0;
 }
 
+static int ice_devlink_misc_irq_rate_get(struct devlink *devlink, u32 id,
+					 struct devlink_param_gset_ctx *ctx,
+					 struct netlink_ext_ack *extack)
+{
+	struct ice_pf *pf = devlink_priv(devlink);
+	struct ice_hw *hw = &pf->hw;
+	u32 val;
+
+	if (!ice_pf_state_is_nominal(pf)) {
+		NL_SET_ERR_MSG_MOD(extack, "The device is not ready");
+		return -EPERM;
+	}
+	
+	val = rd32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index));
+	if (val == U32_MAX) {
+		NL_SET_ERR_MSG_MOD(extack, "The bus is not ready");
+		return -ENXIO;
+	}
+	val <<= ICE_ITR_GRAN_S;
+	if (val > U8_MAX) {
+		NL_SET_ERR_MSG_MOD(extack, "Wrong value read");
+		return -E2BIG;
+	}
+	ctx->val.vu8 = val;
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
+	if (!ice_pf_state_is_nominal(pf)) {
+		NL_SET_ERR_MSG_MOD(extack, "The device is not ready");
+		return -EPERM;
+	}
+
+	wr32(hw, GLINT_ITR(ICE_RX_ITR, pf->oicr_irq.index),
+	     ITR_REG_ALIGN(ctx->val.vu8) >> ICE_ITR_GRAN_S);
+	ice_flush(hw);
+
+	return 0;
+}
+
+static int
+ice_devlink_misc_irq_rate_validate(struct devlink *devlink, u32 id,
+				   union devlink_param_value *val,
+				   struct netlink_ext_ack *extack)
+{
+	struct ice_pf *pf = devlink_priv(devlink);
+
+	if (ice_is_safe_mode(pf)) {
+		NL_SET_ERR_MSG_MOD(extack, "The device is in safe mode");
+		return -EPERM;
+	}
+	if (!IS_ALIGNED(val->vu8, ICE_ITR_GRAN_US)) {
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
@@ -1683,6 +1757,16 @@ static const struct devlink_param ice_dvl_sched_params[] = {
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
@@ -1791,11 +1875,16 @@ int ice_devlink_register_params(struct ice_pf *pf)
 	if (status)
 		goto unregister_rdma_params;
 
+	status = devl_params_register(devlink, ice_dvl_misc_irq_rate_params,
+				      ARRAY_SIZE(ice_dvl_misc_irq_rate_params));
+	if (status)
+		goto unregister_msix_params;
+
 	if (hw->func_caps.common_cap.tx_sched_topo_comp_mode_en)
 		status = devl_params_register(devlink, ice_dvl_sched_params,
 					      ARRAY_SIZE(ice_dvl_sched_params));
 	if (status)
-		goto unregister_msix_params;
+		goto unregister_misc_irq_params;
 
 	value.vu32 = pf->msix.max;
 	devl_param_driverinit_value_set(devlink,
@@ -1813,6 +1902,9 @@ int ice_devlink_register_params(struct ice_pf *pf)
 
 	return 0;
 
+unregister_misc_irq_params:
+	devl_params_unregister(devlink, ice_dvl_misc_irq_rate_params,
+			       ARRAY_SIZE(ice_dvl_misc_irq_rate_params));
 unregister_msix_params:
 	devl_params_unregister(devlink, ice_dvl_msix_params,
 			       ARRAY_SIZE(ice_dvl_msix_params));
@@ -1831,6 +1923,8 @@ void ice_devlink_unregister_params(struct ice_pf *pf)
 			       ARRAY_SIZE(ice_dvl_rdma_params));
 	devl_params_unregister(devlink, ice_dvl_msix_params,
 			       ARRAY_SIZE(ice_dvl_msix_params));
+	devl_params_unregister(devlink, ice_dvl_misc_irq_rate_params,
+			       ARRAY_SIZE(ice_dvl_misc_irq_rate_params));
 
 	if (hw->func_caps.common_cap.tx_sched_topo_comp_mode_en)
 		devl_params_unregister(devlink, ice_dvl_sched_params,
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

