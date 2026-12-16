Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 648AD60A6F5A
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:23:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=AQYpBgBJ;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VqaE2Wu5
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 464E940EC5;
	Wed, 16 Dec 2026 10:23:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id pngGpbCEA3ab; Wed, 16 Dec 2026 10:23:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5D59840EE6
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416630;
	b=iQ5KT3jjs2PTU08XfyKpGxXHOfwP7lAtPW13j+4mj2nn88NGrV/KHa9/dekUFLwF2Y4h
	 pce8WvGbKJ5DnzVICYZ0JRdZ+Ux37a35fIk4w5udDJLb5rw6EsuzMxEE0XO54GRHpCwFn
	 wO1BiiKppg+zmJ0LzmAW9C1prGeuBU/YxEiw16ZZR77DkCgL7NF/D0Z9lZ9jzh7wZ7CkW
	 lNNt8B3zhPIFI0Bp+Q5dhWaaryffhQzrWRev3N1/dDU9Tnem6bb/4P1CDKgSIRbc/N3VH
	 33mlhEaQgt3GEFmtbDZ/bfs9k0eKa3Q1t3vO638VtJwAOHQjdOvHSsQosz7vX2QbK5w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416630;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=iaGezvcVhoC37b3IX6i9TOKFrPkx0wSNVZc05kYRy5U=;
	b=obhKK+7O4jsOdcavkiMPvSrFZXzV3B5byo7KH238Id1bGtzx4nvyrTO0/YAHpaDU2SPf
	 Cf7VG6XFXEeQY0cSaHVbpGIiXW67L9SSN4gRU2B1q10At2SahbTQSCgZ1urIWABbt/5Y4
	 UzGDrI0yFFIiXNrQlGBDPQvoUfjJhbM7iOnRSHDBv4HFJ0XEDh7/1CSyVNKCl1OAWG36A
	 tTJvFra7ec9T/qIQN2fyylUgyTxUTCAGSzi/8teux0tFsh+aZAifR01KL+WV5/tFGrNvf
	 Ap0UKndrvhJEsT2dqvk7G0vUty67DUJc6QjqFCRpiOZuxgvECgoLQ50iuIhzSnf4YwQ==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=VqaE2Wu5;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416630;
	bh=iaGezvcVhoC37b3IX6i9TOKFrPkx0wSNVZc05kYRy5U=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=AQYpBgBJvYLY9aR5cmGaP5+TBqe4zs0nxj0fFbxKgzsGO+e7Fw8HbGMCyleDjSosA
	 tmTr3he0bpajNraqwdtbStmBqgHsmb7casa3PGlXL34kQQ3iLKqlG9mRd+GE5FvrjJ
	 hcd4iG8tEECUhrkLvRZ0WB7QJ3BF9drKHO0ZdeDEbNShbSLrvwGJrovYacCWsc54kW
	 ST21PXNEAIF6p6CNQ/u923fGH6Ia4m9fpRhaPKkGhcvS0CL6bviG9SeNzEn1roZt0E
	 +NKVhZnIb0naD6VbQnCfnwkX/fdmugSxoK8OiDAIuabA1R/V3GEOfk/BI0754MOkCc
	 55TGSwU+7bffw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5D59840EE6;
	Wed, 16 Dec 2026 10:23:50 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id C5D16111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:45 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id AC71140F06
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:45 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id vF54knyqHU87 for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:23:44 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 7D10E40EFB
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::746"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::746; helo=mail-qk1-x746.google.com;
 envelope-from=3rmyiawukd2uvwdqljrrjoh.frplqwho-zluhg-odqolvwv.rvxrvo.ruj@flex--stani.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=VqaE2Wu5
Received: from mail-qk1-x746.google.com (mail-qk1-x746.google.com
 [IPv6:2607:f8b0:4864:20::746])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 7D10E40EFB
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:44 +0000 (UTC)
Received: by mail-qk1-x746.google.com with SMTP id
 af79cd13be357-94e09c4d687so19029085a.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 02:23:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797416623; x=1798021423; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iaGezvcVhoC37b3IX6i9TOKFrPkx0wSNVZc05kYRy5U=;
 b=VqaE2Wu5gCtMeNm/t6gsbIjusgnlqP2x/bbiUqZJbcr06+V2sIMZvgu52RNiqhUqcp
 XLwN990qRwG7E8dBDs+wdKnvXhzDBUiSvKpnDirxEeqayufO8Ane0cc98qtO2rgCdR0N
 NWI2xppK0U/T5nG/tp1H1iAuUjmLd1NNJPcQLGl45SbuYXiJAyJYDsXWTlGH0WA/IV5N
 wt21XWrzXkdNEZPISMrrvQqnlNEDIUIv4JylvId6Wc8AborbSFoeokuQJH6FC6BAz+2K
 TF/rxIGn5wbtBUxxYv3Z0VrKSNpsr+I3VV7vd6wYiplXftYIhjanzdwZJnnlDci3pgds
 qbjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416623; x=1798021423;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iaGezvcVhoC37b3IX6i9TOKFrPkx0wSNVZc05kYRy5U=;
 b=ZfHnlBJZCGpA2/qY8peNmpbrcxf70gsMffA1RB5zcbgE7u5RN8lJtDbDA6FT2z7Mdm
 MryvjgZmuLlZS7c7YtaXT+WeKQsPpNMn1smVLm9VtSJWK/TqgQoXAs46PMCjGTiHwXZA
 rU4N9slG2wMDqzDr4wDBn5hkgxeammxRlFYwEwzJwWZZ4hHNegIqjMX2XCGaTjkBMOmR
 mlHH237TBrv5ifrgi2i+xQMtBYNojEM4n5zbyJ+F8X4rv5EwQgPSMm1ldVSmXHHaoSaG
 oFEz2SdCZ5zqmePUJURqe0CLl8H0zrCs1ASNLDPG6KGHkWgeNTB4EqvCr4TNIWYFJr2l
 tXnQ==
X-Forwarded-Encrypted: i=1;
 AL+hErGsbmvbwfpJOXDRsSSPUCoRsHeHeuM4s+lAjxVQwf3+TueZU4z4oiKq8NOnghQj5TSRw37kfu5QgHw4mMtfDkg=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHWBqPRJCLixperxmwkElf6QuSVRwo+7oUb4aFa1G3Bp2om14+I
 vjJB4XEBxKc52pzzhTiR+FN4nWR3XavhEH4lQnicEs5quJFIBXSsgFQexXO47i2LN3RSd+YRwHD
 C8Q==
X-Received: from qkaw20-n2.prod.google.com
 ([2002:a05:620a:a2d4:20b0:93d:62ab:cee6])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:5383:20b0:94a:d096:ff9d
 with SMTP id af79cd13be357-94d80bfe36emr196276285a.62.1797416622674; Wed, 16
 Dec 2026 02:23:42 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:22 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-6-stani@google.com>
Subject: [PATCH iwl-next v2 05/14] idpf: psp: add support for crypto
 capabilities
From: Stan Iliev <stani@google.com>
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 "David S. Miller" <davem@davemloft.net>, 
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org, linux-kernel@vger.kernel.org, 
 David Decotigny <decot@google.com>, Madhu Chittim <madhu.chittim@intel.com>, 
 Emil Tantilov <emil.s.tantilov@intel.com>,
 Sridhar Samudrala <sridhar.samudrala@intel.com>, 
 Brian Vazquez <brianvv@google.com>, Li Li <boolli@google.com>, 
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Daniel Zahka <daniel.zahka@gmail.com>, 
 Willem de Bruijn <willemdebruijn.kernel@gmail.com>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Content-Type: text/plain; charset="UTF-8"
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
X-Spam-Status: No, score=-26.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for negotiating the crypto offload capabilities:
- Introduce VIRTCHNL2_OP_CRYPTO_GET_CAPS (564),
  enum virtchnl2_cap_crypto and struct virtchnl2_crypto_get_caps.
- Implement idpf_send_get_crypto_caps() in the new
  idpf_psp_virtchnl.c and call it from idpf_psp_negotiate_caps() in
  idpf_psp_init(). PSP stays disabled, without failing probe, unless
  PSP crypto offload and SADB entries are granted with a 21 or 26 bit
  SA index width, and the SA indexes of all the SADB entries fit in
  the width.
- Store the SADB size and the SA index width of the adapter in
  adapter->psp.sadb_entries and adapter->psp.saidx_width.

Signed-off-by: Stan Iliev <stani@google.com>
Reviewed-by: Aleksandr Loktionov <aleksandr.loktionov@intel.com>
---
 drivers/net/ethernet/intel/idpf/Makefile      |  2 +-
 drivers/net/ethernet/intel/idpf/idpf_psp.c    | 61 ++++++++++++++++
 .../net/ethernet/intel/idpf/idpf_psp_def.h    | 10 +++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 71 +++++++++++++++++++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.h   | 13 ++++
 include/linux/net/intel/virtchnl2.h           | 26 +++++++
 6 files changed, 182 insertions(+), 1 deletion(-)
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
 create mode 100644 drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h

diff --git a/drivers/net/ethernet/intel/idpf/Makefile b/drivers/net/ethernet/intel/idpf/Makefile
index 3162ea913417..8db28c228e04 100644
--- a/drivers/net/ethernet/intel/idpf/Makefile
+++ b/drivers/net/ethernet/intel/idpf/Makefile
@@ -21,7 +21,7 @@ idpf-$(CONFIG_IDPF_SINGLEQ)	+= idpf_singleq_txrx.o
 idpf-$(CONFIG_PTP_1588_CLOCK)	+= idpf_ptp.o
 idpf-$(CONFIG_PTP_1588_CLOCK)	+= idpf_virtchnl_ptp.o
 
-idpf-$(CONFIG_INET_PSP)		+= idpf_psp.o
+idpf-$(CONFIG_INET_PSP)		+= idpf_psp.o idpf_psp_virtchnl.o
 
 idpf-y				+= xdp.o
 idpf-y				+= xsk.o
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/ethernet/intel/idpf/idpf_psp.c
index 16b5354b02c4..8d371a3a446a 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
@@ -3,6 +3,59 @@
 #include <net/psp.h>
 
 #include "idpf_psp.h"
+#include "idpf_psp_virtchnl.h"
+
+/**
+ * idpf_psp_negotiate_caps - Negotiate the crypto and PSP capabilities
+ * @adapter: private data struct
+ *
+ * Query the crypto and PSP capabilities granted by the CP, check that they
+ * cover what the driver implements and apply the negotiated values. Must only
+ * be called if VIRTCHNL2_CAP_CRYPTO was negotiated.
+ *
+ * Return: 0 if PSP offload can be used, negative error code otherwise.
+ */
+static int idpf_psp_negotiate_caps(struct idpf_adapter *adapter)
+{
+	struct virtchnl2_crypto_get_caps crypto_caps = { };
+	struct device *dev = &adapter->pdev->dev;
+	u32 sadb_entries;
+	int err;
+
+	err = idpf_send_get_crypto_caps(adapter, &crypto_caps);
+	if (err)
+		return err;
+
+	if (!(le32_to_cpu(crypto_caps.crypto_caps) & VIRTCHNL2_CAP_CRYPTO_PSP)) {
+		dev_notice(dev, "PSP crypto offload not granted by CP\n");
+		return -EOPNOTSUPP;
+	}
+
+	if (crypto_caps.saidx_width != IDPF_PSP_SAIDX_WIDTH_21 &&
+	    crypto_caps.saidx_width != IDPF_PSP_SAIDX_WIDTH_26) {
+		dev_err(dev, "Unsupported PSP SA index width %u\n",
+			crypto_caps.saidx_width);
+		return -EOPNOTSUPP;
+	}
+
+	sadb_entries = le32_to_cpu(crypto_caps.num_sadb_entries);
+	if (!sadb_entries) {
+		dev_notice(dev, "No PSP SADB entries granted by CP\n");
+		return -EOPNOTSUPP;
+	}
+
+	/* The SA indexes of all the SADB entries must fit in the width */
+	if (sadb_entries > BIT(crypto_caps.saidx_width)) {
+		dev_err(dev, "%u PSP SADB entries don't fit in %u bit SA indexes\n",
+			sadb_entries, crypto_caps.saidx_width);
+		return -EOPNOTSUPP;
+	}
+
+	adapter->psp.sadb_entries = sadb_entries;
+	adapter->psp.saidx_width = crypto_caps.saidx_width;
+
+	return 0;
+}
 
 /**
  * idpf_psp_init - Initialize PSP offload
@@ -18,6 +71,7 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 {
 	struct idpf_adapter_psp *psp = &adapter->psp;
 	struct device *dev = &adapter->pdev->dev;
+	int err;
 
 	WRITE_ONCE(psp->enabled, false);
 
@@ -26,6 +80,13 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 		return;
 	}
 
+	err = idpf_psp_negotiate_caps(adapter);
+	if (err) {
+		dev_warn(dev, "PSP disabled, capability negotiation failed: %d\n",
+			 err);
+		return;
+	}
+
 	WRITE_ONCE(psp->enabled, true);
 }
 
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
index 2edb114784c1..3a9e40284106 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
@@ -5,15 +5,25 @@
 
 #include <net/psp.h>
 
+/* SA index widths supported by the driver, negotiated per adapter with
+ * VIRTCHNL2_OP_CRYPTO_GET_CAPS, see idpf_psp_negotiate_caps().
+ */
+#define IDPF_PSP_SAIDX_WIDTH_21		21
+#define IDPF_PSP_SAIDX_WIDTH_26		26
+
 /**
  * struct idpf_adapter_psp - PSP offload state of an adapter
  * @enabled: PSP was negotiated with the CP in the last core init, see
  *	     idpf_is_psp_ena()
+ * @sadb_entries: SADB size granted by VIRTCHNL2_OP_CRYPTO_GET_CAPS
+ * @saidx_width: SA index width granted by VIRTCHNL2_OP_CRYPTO_GET_CAPS
  * @psp_dev: the PSP device, see idpf_psp_register()
  * @caps: capabilities of @psp_dev
  */
 struct idpf_adapter_psp {
 	bool enabled;
+	u32 sadb_entries;
+	u8 saidx_width;
 	struct psp_dev *psp_dev;
 	struct psp_dev_caps caps;
 };
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
new file mode 100644
index 000000000000..65f7a9f63f90
--- /dev/null
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
@@ -0,0 +1,71 @@
+// SPDX-License-Identifier: GPL-2.0-only
+
+#include "idpf_psp_virtchnl.h"
+#include "idpf_virtchnl.h"
+
+/**
+ * idpf_print_crypto_caps - Print values inside virtchnl2_crypto_get_caps
+ * @adapter: Driver specific private structure
+ * @caps: Pointer to virtchnl2_crypto_get_caps structure
+ */
+static void idpf_print_crypto_caps(struct idpf_adapter *adapter,
+				   const struct virtchnl2_crypto_get_caps *caps)
+{
+	u32 num_sadb_entries = le32_to_cpu(caps->num_sadb_entries);
+	u32 crypto_caps = le32_to_cpu(caps->crypto_caps);
+
+	dev_dbg(&adapter->pdev->dev,
+		"virtchnl2_crypto_get_caps: crypto_caps=0x%08x (PSP=%u), num_sadb_entries=%u, saidx_width=%u\n",
+		crypto_caps, !!(crypto_caps & VIRTCHNL2_CAP_CRYPTO_PSP),
+		num_sadb_entries, caps->saidx_width);
+}
+
+/**
+ * idpf_send_get_crypto_caps - Send VIRTCHNL2_OP_CRYPTO_GET_CAPS request to CP
+ * @adapter: Driver specific private structure
+ * @caps: Output buffer for virtchnl2_crypto_get_caps
+ *
+ * Request the PSP crypto offload. Must only be sent if VIRTCHNL2_CAP_CRYPTO
+ * was granted.
+ *
+ * Return: 0 on success, negative on failure.
+ */
+int idpf_send_get_crypto_caps(struct idpf_adapter *adapter,
+			      struct virtchnl2_crypto_get_caps *caps)
+{
+	struct libie_ctlq_xn_send_params xn_params = {
+		.chnl_opcode	= VIRTCHNL2_OP_CRYPTO_GET_CAPS,
+		.timeout_ms	= IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC,
+	};
+	struct virtchnl2_crypto_get_caps *send_caps;
+	int err;
+
+	/* Too large to be sent from the stack */
+	send_caps = kzalloc_obj(*send_caps);
+	if (!send_caps)
+		return -ENOMEM;
+
+	send_caps->crypto_caps = cpu_to_le32(VIRTCHNL2_CAP_CRYPTO_PSP);
+
+	err = idpf_send_mb_msg_kfree(adapter, &xn_params, send_caps,
+				     sizeof(*send_caps));
+	if (err) {
+		dev_err(&adapter->pdev->dev, "Failed to get crypto caps: %d\n",
+			err);
+		return err;
+	}
+
+	if (xn_params.recv_mem.iov_len < sizeof(*caps)) {
+		dev_err(&adapter->pdev->dev, "Invalid crypto caps reply size: %zu\n",
+			xn_params.recv_mem.iov_len);
+		err = -EIO;
+		goto release_rx;
+	}
+
+	memcpy(caps, xn_params.recv_mem.iov_base, sizeof(*caps));
+	idpf_print_crypto_caps(adapter, caps);
+
+release_rx:
+	libie_ctlq_release_rx_buf(&xn_params.recv_mem);
+	return err;
+}
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
new file mode 100644
index 000000000000..cf82ac9182ef
--- /dev/null
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
@@ -0,0 +1,13 @@
+/* SPDX-License-Identifier: GPL-2.0-only */
+
+#ifndef _IDPF_PSP_VIRTCHNL_H_
+#define _IDPF_PSP_VIRTCHNL_H_
+
+#include <linux/net/intel/libie/controlq.h>
+
+#include "idpf_psp.h"
+
+int idpf_send_get_crypto_caps(struct idpf_adapter *adapter,
+			      struct virtchnl2_crypto_get_caps *caps);
+
+#endif /* !_IDPF_PSP_VIRTCHNL_H_ */
diff --git a/include/linux/net/intel/virtchnl2.h b/include/linux/net/intel/virtchnl2.h
index 926396e4410c..9df7e417e2ce 100644
--- a/include/linux/net/intel/virtchnl2.h
+++ b/include/linux/net/intel/virtchnl2.h
@@ -84,6 +84,8 @@ enum virtchnl2_op {
 	VIRTCHNL2_OP_ADD_FLOW_RULE			= 551,
 	VIRTCHNL2_OP_GET_FLOW_RULE			= 552,
 	VIRTCHNL2_OP_DEL_FLOW_RULE			= 553,
+	/* Crypto/PSP opcodes */
+	VIRTCHNL2_OP_CRYPTO_GET_CAPS			= 564,
 };
 
 /**
@@ -1819,4 +1821,28 @@ struct virtchnl2_flow_rule_add_del {
 };
 VIRTCHNL2_CHECK_STRUCT_LEN(8, virtchnl2_flow_rule_add_del);
 
+/* Generic crypto offload types */
+enum virtchnl2_cap_crypto {
+	VIRTCHNL2_CAP_CRYPTO_PSP			= BIT(0),
+};
+
+/**
+ * struct virtchnl2_crypto_get_caps - Crypto global capabilities
+ * @crypto_caps: See enum virtchnl2_cap_crypto
+ * @num_sadb_entries: Number of SADB entries of the function, not shared with
+ *		      the other functions of the device
+ * @saidx_width: SA index width in bits
+ * @padding: Padding to 256 bytes
+ *
+ * Request and response of VIRTCHNL2_OP_CRYPTO_GET_CAPS. On input @crypto_caps
+ * holds the requested capabilities, on output the granted ones.
+ */
+struct virtchnl2_crypto_get_caps {
+	__le32 crypto_caps;
+	__le32 num_sadb_entries;
+	u8 saidx_width;
+	u8 padding[247];
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(256, virtchnl2_crypto_get_caps);
+
 #endif /* _VIRTCHNL_2_H_ */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

