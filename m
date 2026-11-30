Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45423606A320
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 22:37:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wGi8smJJ;
	dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org header.a=rsa-sha256 header.s=42 header.b=QRDAO9b/
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1B69A607C6;
	Mon, 30 Nov 2026 22:37:08 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id wgwoBompif5H; Mon, 30 Nov 2026 22:37:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3A60C607D2
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796078227;
	b=dgn6er3jZaCsoEDQCJt0ZdzpudfP+jawNwW/TYIqD1aZ+yGKpEkvFqBddNJetwZsaKAh
	 0ur89dkbYLp44ImK8vU9ELrHBU8ehYnlOwLgrcLCRnoerCkCP/G5pYWAsvyN7mY5ICN7O
	 qJu50wkOh5kB5yUjDln5xS1qYfacqOgkyEyBCraj6mjNZRuMk1vkR1pFAGft8G73MGlIZ
	 dyajOCu9+fXtWheFCwoWZtmApLH7Dqk0VrKDI79LQ3oph2hDWs3+LwDM/Yc6RIEDEvdmk
	 yS0WQXBjBmEAJQsQN8QDIZ+JcdavWj5vd05pFVoXM0VZXb98RDntEoNlvf9ruOMLZxQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796078227;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=NYuUz8WwADW6NQ3L5sI1R4eqIxxyBH9fdlHkc9AMhJ0=;
	b=HR7Egkl75KSpW4pbC5lKKsEEOjBnf94k5ZnhdiPvnL4EReZnZFjae2V9Z3oRU7g6n0s8
	 MKe+XKDxngf3ImIE3XRJqL+8VXjW3l3qli53vqCszIH148jstq8dQmvsP+VrQVxuWwOwT
	 Q+wVBSGS2+XSH5E+Q5s4kh44pIVz5+kIQIeWyUImkZjVZm/bw4/PFI5Qawza4MnELjTuW
	 8EVw2KgbeZD/JpHtujn8+N60fCR6f+Rh3XbhAJZ4j1Sk/bkgEj37pmzCDL+NCmVKdiTYn
	 AZ9BgZfDYACS24hguLEDHi0N0dcNlFn7/eSUev9x39S6d/mLztq6CdgNptBN7hCWbbQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796078227;
	bh=NYuUz8WwADW6NQ3L5sI1R4eqIxxyBH9fdlHkc9AMhJ0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wGi8smJJp84xeE5Iw65GRhTqRyDMgXnq84rBWJswGjK34odOpu/kQinCOdJccjcWW
	 V5GAiV6AgVBogoEQFjrvlA9olQM9yyohRwgLUKHy2UzRCyyiCw1Tqrz/yQ8qcEH9KA
	 GyKkrOH/Tjl71AFTwj6jrV5BTFZBzeuh+8GtrT12mNVNjdsM6JW+PZZmqDk+cXrdmo
	 y3YnAoEBjuiJz9l6KWPA02/IocrWsZLfXTl5vHZPIhnn7Uzw8zC6v8n3bGb5HUDCzE
	 lcUG7hW5/QOk25Sv3OstZUiXxSeyiOTK630WVzB+myzzuNkQz3B7T+MMLPUBmJ0y0/
	 rUy780z5dMHNg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 3A60C607D2;
	Mon, 30 Nov 2026 22:37:07 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id E604B49E
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 22:37:05 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D7F384020D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 22:37:05 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id MtGu06l054J4 for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 22:37:05 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6985140079
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2a01:4f8:192:486::2:0"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2a01:4f8:192:486::2:0; helo=hr2.samba.org;
 envelope-from=metze@samba.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=samba.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (3072-bit key) header.d=samba.org header.i=@samba.org
 header.a=rsa-sha256 header.s=42 header.b=QRDAO9b/
Received: from hr2.samba.org (hr2.samba.org [IPv6:2a01:4f8:192:486::2:0])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6985140079
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 22:37:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=samba.org; 
 s=42; h=Message-ID:Date:Cc:To:From;
 bh=NYuUz8WwADW6NQ3L5sI1R4eqIxxyBH9fdlHkc9AMhJ0=; b=QRDAO9b/1VZP6EimIRTOHNXUAe
 n9/svkU+dBRiPpnmhEm0PRDg4y5MTu7E/YjXl01vnlPHW7xmr61I2Og/dMo/fSzBo7WEh8pOv30Mk
 ycJE6Pvjbc81B34RHRWcEx0vWHZC89iHSoM4Or6kCUKEfyZ9IqzF47ZMht/fL05eZwrJj3155r7zi
 5/8CByhL1Y6g3v/d03s9Q7NRH2iaKnjevwESW6uuw6PooDIIxQ9FUTXUt1+gv90RwQaJHA0szCcVO
 5HhR0IX3BXVFzYG+NT5WjHu2ValcEj01snhaR3aHMGizIKTyQwWhA4NpHEetI+xer4SeD9NG+wx7P
 N7/eIrpbA40AacMpQU9UQvXNF5En1g8btXFTDJYyHnDzWCZCyjDytZzHpuZweJYvdvQt0IZDODzdR
 0YNUz8FV5y0LUMdI0QJ+yGlx5aQ3lwUxLiDcBsYvKE7Qsiua7iMfRMwNETTPeNaRfnkpm7AjM6S8R
 /VAdObKn2uyMDSzevZaO4akR;
Received: from [127.0.0.2] (localhost [127.0.0.1])
 by hr2.samba.org with esmtpsa
 (TLS1.3:ECDHE_SECP256R1__ECDSA_SECP256R1_SHA256__CHACHA20_POLY1305:256)
 (Exim) id 1xY9Zw-000000005iK-0R9Z; Mon, 30 Nov 2026 22:10:32 +0000
From: Stefan Metzmacher <metze@samba.org>
To: netdev@vger.kernel.org
Cc: metze@samba.org, Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Tatyana Nikolova <tatyana.e.nikolova@intel.com>,
 Jacob Moroni <jmoroni@google.com>, Jiri Pirko <jiri@resnulli.us>,
 Leon Romanovsky <leon@kernel.org>, intel-wired-lan@lists.osuosl.org,
 linux-rdma@vger.kernel.org, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Willem de Bruijn <willemb@google.com>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>,
 Randy Dunlap <rdunlap@infradead.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 linux-doc@vger.kernel.org
Subject: [PATCH net-next 3/3] ice: support the enable_rdma devlink param in
 runtime cmode
Date: Mon, 30 Nov 2026 23:10:00 +0100
Message-ID: <04b80a45d0b1544b0b32e9ee72223f09005fa51c.1796076486.git.metze@samba.org>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <cover.1796076486.git.metze@samba.org>
References: <cover.1796076486.git.metze@samba.org>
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The enable_rdma devlink param controls whether the RDMA auxiliary
device (irdma) is instantiated, but only in driverinit cmode. Changing
it requires a devlink reload, which also unregisters the netdev, so
its addresses, routes and other configuration are lost.

Add the runtime cmode, which only unplugs or plugs the RDMA auxiliary
device and leaves the netdev alone:

  devlink dev param set pci/0000:03:00.0 name enable_rdma \
          value false cmode runtime

Unlike setting both enable_roce and enable_iwarp to false, the
selected RDMA protocol is kept, and the auxiliary device stays
unplugged after a reset or when switching between RoCEv2 and iWARP,
as ice_plug_aux_dev() checks the new ICE_FLAG_RDMA_RUNTIME_DIS.

Enabling it at runtime requires it to be enabled in driverinit cmode
and enable_roce or enable_iwarp to be set, and a reload resets it to
the driverinit value, like for mlx5.

Cc: Tony Nguyen <anthony.l.nguyen@intel.com>
Cc: Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Tatyana Nikolova <tatyana.e.nikolova@intel.com>
Cc: Jacob Moroni <jmoroni@google.com>
Cc: Jiri Pirko <jiri@resnulli.us>
Cc: Leon Romanovsky <leon@kernel.org>
Cc: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org
Cc: linux-rdma@vger.kernel.org
Cc: "David S. Miller" <davem@davemloft.net>
Cc: Eric Dumazet <edumazet@kernel.org>
Cc: Jakub Kicinski <kuba@kernel.org>
Cc: Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>
Cc: Willem de Bruijn <willemb@google.com>
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: Randy Dunlap <rdunlap@infradead.org>
Cc: Andrew Lunn <andrew+netdev@lunn.ch>
Cc: linux-doc@vger.kernel.org
Signed-off-by: Stefan Metzmacher <metze@samba.org>
---
 Documentation/networking/devlink/ice.rst      |  7 ++
 .../net/ethernet/intel/ice/devlink/devlink.c  | 66 ++++++++++++++++++-
 drivers/net/ethernet/intel/ice/ice.h          |  1 +
 drivers/net/ethernet/intel/ice/ice_idc.c      |  5 +-
 4 files changed, 75 insertions(+), 4 deletions(-)

diff --git a/Documentation/networking/devlink/ice.rst b/Documentation/networking/devlink/ice.rst
index 792e9f8c846a..0db36e85e522 100644
--- a/Documentation/networking/devlink/ice.rst
+++ b/Documentation/networking/devlink/ice.rst
@@ -22,6 +22,13 @@ Parameters
    * - ``enable_iwarp``
      - runtime
      - mutually exclusive with ``enable_roce``
+   * - ``enable_rdma``
+     - driverinit, runtime
+     - Controls whether the RDMA auxiliary device (irdma) is instantiated.
+       In runtime mode it is unplugged or plugged again without reloading
+       the PF, so the netdev and its configuration stay. Enabling it in
+       runtime mode requires it to be enabled in driverinit mode, and a
+       reload resets the runtime mode to the driverinit value.
    * - ``tx_scheduling_layers``
      - permanent
      - The ice hardware uses hierarchical scheduling for Tx with a fixed
diff --git a/drivers/net/ethernet/intel/ice/devlink/devlink.c b/drivers/net/ethernet/intel/ice/devlink/devlink.c
index 5a69f0f8a7bc..8d816631df69 100644
--- a/drivers/net/ethernet/intel/ice/devlink/devlink.c
+++ b/drivers/net/ethernet/intel/ice/devlink/devlink.c
@@ -1268,6 +1268,9 @@ static int ice_devlink_reinit_up(struct ice_pf *pf)
 	if (err)
 		goto unroll_pf_init;
 
+	/* a reload resets enable_rdma to its driverinit value */
+	clear_bit(ICE_FLAG_RDMA_RUNTIME_DIS, pf->flags);
+
 	/* No need to take devl_lock, it's already taken by devlink API */
 	err = ice_load(pf);
 	if (err)
@@ -1626,6 +1629,62 @@ ice_devlink_msix_min_pf_validate(struct devlink *devlink, u32 id,
 	return 0;
 }
 
+static int ice_devlink_enable_rdma_get(struct devlink *devlink, u32 id,
+				       struct devlink_param_gset_ctx *ctx,
+				       struct netlink_ext_ack *extack)
+{
+	struct ice_pf *pf = devlink_priv(devlink);
+
+	ctx->val.vbool = ice_is_rdma_ena(pf) &&
+			 !test_bit(ICE_FLAG_RDMA_RUNTIME_DIS, pf->flags);
+
+	return 0;
+}
+
+/*
+ * In runtime cmode the RDMA auxiliary device is unplugged or plugged
+ * again, without reloading the PF, so the netdev and its configuration
+ * stay. While it is disabled, ice_plug_aux_dev() does nothing, e.g. after
+ * a reset or when switching between RoCEv2 and iWARP. A reload resets it
+ * to the value of the driverinit cmode.
+ */
+static int ice_devlink_enable_rdma_set(struct devlink *devlink, u32 id,
+				       struct devlink_param_gset_ctx *ctx,
+				       struct netlink_ext_ack *extack)
+{
+	struct ice_pf *pf = devlink_priv(devlink);
+	bool disable = !ctx->val.vbool;
+	int ret;
+
+	if (!disable && !ice_is_rdma_ena(pf)) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "RDMA is disabled in driverinit cmode, enable it there and reload");
+		return -EOPNOTSUPP;
+	}
+
+	if (test_bit(ICE_FLAG_RDMA_RUNTIME_DIS, pf->flags) == disable)
+		return 0;
+
+	if (disable) {
+		set_bit(ICE_FLAG_RDMA_RUNTIME_DIS, pf->flags);
+		ice_unplug_aux_dev(pf);
+		return 0;
+	}
+
+	if (!pf->cdev_info || !pf->cdev_info->rdma_protocol) {
+		NL_SET_ERR_MSG_MOD(extack,
+				   "Neither enable_roce nor enable_iwarp is set");
+		return -EOPNOTSUPP;
+	}
+
+	clear_bit(ICE_FLAG_RDMA_RUNTIME_DIS, pf->flags);
+	ret = ice_plug_aux_dev(pf);
+	if (ret)
+		set_bit(ICE_FLAG_RDMA_RUNTIME_DIS, pf->flags);
+
+	return ret;
+}
+
 static int ice_devlink_enable_rdma_validate(struct devlink *devlink, u32 id,
 					    union devlink_param_value *val,
 					    struct netlink_ext_ack *extack)
@@ -1654,8 +1713,11 @@ static const struct devlink_param ice_dvl_rdma_params[] = {
 			      ice_devlink_enable_iw_get,
 			      ice_devlink_enable_iw_set,
 			      ice_devlink_enable_iw_validate),
-	DEVLINK_PARAM_GENERIC(ENABLE_RDMA, BIT(DEVLINK_PARAM_CMODE_DRIVERINIT),
-			      NULL, NULL, ice_devlink_enable_rdma_validate),
+	DEVLINK_PARAM_GENERIC(ENABLE_RDMA, BIT(DEVLINK_PARAM_CMODE_DRIVERINIT) |
+			      BIT(DEVLINK_PARAM_CMODE_RUNTIME),
+			      ice_devlink_enable_rdma_get,
+			      ice_devlink_enable_rdma_set,
+			      ice_devlink_enable_rdma_validate),
 };
 
 static const struct devlink_param ice_dvl_msix_params[] = {
diff --git a/drivers/net/ethernet/intel/ice/ice.h b/drivers/net/ethernet/intel/ice/ice.h
index 432da05c48c0..98555265fbaa 100644
--- a/drivers/net/ethernet/intel/ice/ice.h
+++ b/drivers/net/ethernet/intel/ice/ice.h
@@ -526,6 +526,7 @@ enum ice_pf_flags {
 	ICE_FLAG_GNSS,			/* GNSS successfully initialized */
 	ICE_FLAG_DPLL,			/* SyncE/PTP dplls initialized */
 	ICE_FLAG_LLDP_AQ_FLTR,
+	ICE_FLAG_RDMA_RUNTIME_DIS,	/* enable_rdma disabled in runtime cmode */
 	ICE_PF_FLAGS_NBITS		/* must be last */
 };
 
diff --git a/drivers/net/ethernet/intel/ice/ice_idc.c b/drivers/net/ethernet/intel/ice/ice_idc.c
index 102d63c3018b..01a14b9f8f6a 100644
--- a/drivers/net/ethernet/intel/ice/ice_idc.c
+++ b/drivers/net/ethernet/intel/ice/ice_idc.c
@@ -299,9 +299,10 @@ int ice_plug_aux_dev(struct ice_pf *pf)
 	int ret;
 
 	/* if this PF doesn't support a technology that requires auxiliary
-	 * devices, then gracefully exit
+	 * devices, or it was disabled via enable_rdma in runtime cmode,
+	 * then gracefully exit
 	 */
-	if (!ice_is_rdma_ena(pf))
+	if (!ice_is_rdma_ena(pf) || test_bit(ICE_FLAG_RDMA_RUNTIME_DIS, pf->flags))
 		return 0;
 
 	cdev = pf->cdev_info;
-- 
2.43.0

