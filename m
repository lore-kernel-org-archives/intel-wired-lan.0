Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89567606BAF9
	for <intel-wired-lan@archiver.kernel.org>; Wed, 16 Dec 2026 10:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Lw/Svo9T;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=nq0NuD5n
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 6CE9C82110;
	Wed, 16 Dec 2026 10:23:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XHa40MLMYWRb; Wed, 16 Dec 2026 10:23:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 5D6B082108
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797416633;
	b=ewVJYzwHRbro5ToNfKPXwGLAwzsH/yzl8TA5WZpm8vEs7ybiD+qrvRkothYU9YMcMUyb
	 kcJcsif6FruuVP39P86XiQODYbsvhVous62OIWheF0PxGuvb65aVmMtX/QFAOR5oV2xJi
	 IsO1jv3wyngBw8RJ4qsjFTDydb/gE1Rwh6pEHKPCyEoeCFRVLpW2N/Rfi6Bz8bJV/veMg
	 Nw/ZHMqYugvAr1DnsywKDxETQnDigx9gegnTJ0s5E56UbaZmatAdi+NJ7rWkiQrmYBgQK
	 f/6xp19fwCZ2rwqtWToUfHe/kgQqfE4fbKMicoXqrs2yJnQ02/HVPgOloX/KP/39iUQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797416633;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sFhhjYxOpUx8LzYC6AXYBnXP0XeUVC0ZlpEq3JUzhxk=;
	b=l9xtElDTWIrjIrAGeIwsSkieeCuBA6IewfUAbGUyXJotLFIGQeL9QddAvn4WKnCMAcN3
	 o4OKfZpDCJD6T2fiEDPXh0X1MMcMtdXUeF583SlInaWUq1NbD9gbUNG5TrPlQTgArh2WH
	 oVHzmTsnv1GMquOJA4TrM9U3mVIhm4MJ24QxnwuEnqzRdxQvp1xS/wuz8JS4EC3ncAQyI
	 lrjvp+f7JftYlCRc7c4NzPl54EGShm9IrPe1XS+zaEX0xX54/2NDYUx6pxxwEaPTYdEAJ
	 H4IqrzKhQfxiu+JHGoXz6AJPVhhaQGfX/oKf3JQpocX24EPQcdLDlS34byTDcTkfP1A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797416633;
	bh=sFhhjYxOpUx8LzYC6AXYBnXP0XeUVC0ZlpEq3JUzhxk=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Lw/Svo9Tj9v0K0JmAMaRU0HfMoqtvjafzdJ4+MjEeskqpuEBlw4n6KQHBO0eQMxIZ
	 Ij6WtMCPRecNKyL6Ii6RU7k4YVtClPxZcDT8Y4wmX8JQW3LdKbaK+L2JjN1/mhcJmr
	 RGOAl/OJhQOfKbnK7ugguh9OMcn2b2clZsNuASEFvjgzj0rxG89Ep05IbsNWl664QG
	 UV2iBvw2aKsC1qkhmWihRBf7mJojhmgGA7ZoR/xGpudtT2i6Oy+5YJxm2zlyMFlwQ2
	 eu3VdOyow18hmWqV9obYy+KjwwEaGgflc2BXYSMzrNn6uxaCo6LC3Jx3bcSe/0OmT2
	 CPNvBwBeoS7xQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5D6B082108;
	Wed, 16 Dec 2026 10:23:53 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B8933111
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:48 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 9C40E40EE6
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id qIEhhkVgaUAb for <intel-wired-lan@lists.osuosl.org>;
 Wed, 16 Dec 2026 10:23:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 8712340F19
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::746"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::746; helo=mail-qk1-x746.google.com;
 envelope-from=3swyiawukd2gyzgtomuumrk.iusotzkr-coxkj-rgtroyzy.uyauyr.uxm@flex--stani.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=nq0NuD5n
Received: from mail-qk1-x746.google.com (mail-qk1-x746.google.com
 [IPv6:2607:f8b0:4864:20::746])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 8712340F19
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 10:23:47 +0000 (UTC)
Received: by mail-qk1-x746.google.com with SMTP id
 af79cd13be357-94b075c37d7so400453785a.2
 for <intel-wired-lan@lists.osuosl.org>; Wed, 16 Dec 2026 02:23:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797416626; x=1798021426; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=sFhhjYxOpUx8LzYC6AXYBnXP0XeUVC0ZlpEq3JUzhxk=;
 b=nq0NuD5nnf7rTLDuFzyZ7iJaUHb1bgODrnCVwXvwFaUCpmr3+tCsdWvFzEIM6p/QMA
 31uYjI9/i+1doNzFW0g7ZyxvEWVMBDU4qlj+Ds3/ZbqqTL/hmxr4pFFKRJ6BK1AZAFu6
 aq2nGZwFFIpYkE00PZb7WhvY7KFT6V/RWFLrLlGcPN+twhW0iaTcRFiEKsJvIbESfKyZ
 0Rwhu5s0Uw2K7AAiRTvmc7j/1w1M4sYZhePYrrNIFFXqLiUncj1JTVrlqrS67ziSaZcL
 GBIqQNuT1v4Hk/t2pYwiAc0B4ZecR7jCWcHa8byht4wmF5Np00CUQ76pGlaYwlilOVox
 mi5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797416626; x=1798021426;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=sFhhjYxOpUx8LzYC6AXYBnXP0XeUVC0ZlpEq3JUzhxk=;
 b=IAgl15bIds09yL3CJFkVLtIY6/lpqAYn8XAtA/PutDxJZ63okHdgUCVPGHKyShsHFY
 /Jk8tZ1xTxh8wTWtBOcQaaBDzjFOqgQ5ZLWKh+lugIiyWZz33hsMGWqhkrmpwcHD3exT
 2Y4RagWLfQBKX9NSmdTXZ1UYA3BCxZU9PXdTa19JJj2CPo/zgJVzqMLrzLLD58ivCdzK
 eDnvKql7eeOsJ23PdwgJQuHJyZoIPoAq5Vm79UhVTsKXjjXQX/AMD2uZzgyCUypIw+4H
 TYIPjazSHFzbRDY72trEpV0ejE0kXSZpJTOtv69xrhdEAZtEe0fZ9UYys2bKIJtMmaJo
 A/uA==
X-Forwarded-Encrypted: i=1;
 AL+hErHvzGGuMaK8LQs80qppLoVPUcOkNfRV+H90lB6wHxsN+VgW74qcn6ABFsUBg5REJMfX/nV1DN6Q7fzwPsCv8Zo=@lists.osuosl.org
X-Gm-Message-State: AB4q+uFZPMX4hbBnNv+ZYnrjFw1ko6ynOcohpRhcKIT2Xdj6Fu3OD+4a
 ic8FbKpB/n1c2JylQAjsN1vkhnebhrWjwGV51yJJOEXxZ49WGx80HHZOs32B6O0BHfIXaHg4LiD
 2zg==
X-Received: from qkoy22.prod.google.com ([2002:a05:620a:25d6:b0:94d:4212:406a])
 (user=stani job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:620a:450e:b0:94c:9cc1:df3f
 with SMTP id af79cd13be357-94d7f978b11mr312722985a.25.1797416625765; Wed, 16
 Dec 2026 02:23:45 -0800 (PST)
Date: Wed, 16 Dec 2026 10:23:26 +0000
In-Reply-To: <20261216102331.1525250-1-stani@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261216102331.1525250-1-stani@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216102331.1525250-10-stani@google.com>
Subject: [PATCH iwl-next v2 09/14] idpf: psp: add support for psp statistics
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
 "Gustavo A. R. Silva" <gustavoars@kernel.org>, linux-hardening@vger.kernel.org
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for the PSP device statistics:
- Introduce VIRTCHNL2_OP_GET_PSP_STATS (566),
  enum virtchnl2_psp_stats_type,
  struct virtchnl2_psp_stats_request,
  struct virtchnl2_psp_global_stats_response,
  struct virtchnl2_psp_common_stats and
  struct virtchnl2_psp_addon_stats.
- Implement idpf_send_get_psp_stats(): only the requested stat groups
  present in the reply are reported as supported.
- Implement the get_stats PSP device op. The last statistics read are
  kept in adapter->psp.stats and reported when they can't be read,
  e.g. during a reset. They are cleared when PSP is negotiated again:
  the next PSP device doesn't report the ones of the previous one. The
  two stat groups are supported independently of each other. The CP
  only reports device-wide counters: they cover the PSP packets of the
  whole device, not only the ones of this function.

Signed-off-by: Stan Iliev <stani@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_psp.c    | 58 ++++++++++++++
 .../net/ethernet/intel/idpf/idpf_psp_def.h    | 14 ++++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.c   | 52 +++++++++++++
 .../ethernet/intel/idpf/idpf_psp_virtchnl.h   |  2 +
 include/linux/net/intel/virtchnl2.h           | 75 +++++++++++++++++++
 5 files changed, 201 insertions(+)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/ethernet/intel/idpf/idpf_psp.c
index 94d508ba51f6..c82dd9d5b000 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c
@@ -106,6 +106,9 @@ void idpf_psp_init(struct idpf_adapter *adapter)
 	psp->generation = 0;
 	psp->cp_gen_valid = false;
 
+	/* Nor does it report the last statistics of the previous one */
+	memset(&psp->stats, 0, sizeof(psp->stats));
+
 	/* The counters cover the time since the core init */
 	atomic_set(&psp->keys_allocated, 0);
 
@@ -292,11 +295,66 @@ static int idpf_psp_key_rotate(struct psp_dev *psd,
 	return 0;
 }
 
+/**
+ * idpf_psp_get_stats - Get the PSP device statistics
+ * @psd: PSP device
+ * @stats: statistics to fill in
+ *
+ * Read the PSP statistics with VIRTCHNL2_OP_GET_PSP_STATS. The
+ * last statistics read are reported if they can't be read, e.g. during reset.
+ * The CP only reports device-wide counters: they cover the PSP packets of the
+ * whole device, not only the ones of this function.
+ */
+static void idpf_psp_get_stats(struct psp_dev *psd, struct psp_dev_stats *stats)
+{
+	struct idpf_adapter *adapter = idpf_netdev_to_adapter(psd->main_netdev);
+	struct idpf_psp_dev_stats *cur = &adapter->psp.stats;
+	struct virtchnl2_psp_global_stats_response resp;
+	u32 supported;
+
+	if (!idpf_send_get_psp_stats(adapter, &resp)) {
+		supported = le32_to_cpu(resp.supported_stats);
+
+		if (supported & VIRTCHNL2_PSP_STAT_COMMON) {
+			const struct virtchnl2_psp_common_stats *cs =
+				&resp.common_stats;
+
+			cur->rx_packets = le64_to_cpu(cs->rx_decrypted_packets);
+			cur->rx_bytes = le64_to_cpu(cs->rx_decrypted_bytes);
+			cur->rx_auth_fail = le32_to_cpu(cs->rx_auth_failures);
+			/* PSP spec: rx_error counts length/framing errors,
+			 * rx_bad miscellaneous errors.
+			 */
+			cur->rx_error = le32_to_cpu(cs->rx_bad_packets);
+			cur->rx_bad = le32_to_cpu(cs->rx_misc_errors);
+			cur->tx_packets = le64_to_cpu(cs->tx_encrypted_packets);
+			cur->tx_bytes = le64_to_cpu(cs->tx_encrypted_bytes);
+			cur->tx_error = (u64)le32_to_cpu(cs->tx_misc_errors) +
+					le32_to_cpu(cs->tx_bad_packets);
+		}
+
+		/* The stat groups are supported independently */
+		if (supported & VIRTCHNL2_PSP_STAT_ADDON)
+			cur->tx_inv_sa =
+				le32_to_cpu(resp.addon_stats.tx_inv_sa_packets);
+	}
+
+	stats->rx_packets = cur->rx_packets;
+	stats->rx_bytes = cur->rx_bytes;
+	stats->rx_auth_fail = cur->rx_auth_fail;
+	stats->rx_error = cur->rx_error;
+	stats->rx_bad = cur->rx_bad;
+	stats->tx_packets = cur->tx_packets;
+	stats->tx_bytes = cur->tx_bytes;
+	stats->tx_error = cur->tx_error + cur->tx_inv_sa;
+}
+
 /* PSP device operations, see idpf_psp_register() */
 static struct psp_dev_ops idpf_psp_ops = {
 	.set_config	= idpf_psp_set_config,
 	.rx_spi_alloc	= idpf_psp_rx_spi_alloc,
 	.key_rotate	= idpf_psp_key_rotate,
+	.get_stats	= idpf_psp_get_stats,
 };
 
 /**
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
index f6618b564faa..492622ae142a 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_def.h
@@ -42,6 +42,9 @@ struct idpf_psp_rx_key {
  *	    idpf_psp_gen_sync()
  * @cp_gen_valid: @cp_gen is set. The three are protected by the PSP device
  *		  lock.
+ * @stats: last PSP device statistics read with
+ *	   VIRTCHNL2_OP_GET_PSP_STATS, protected by the PSP device
+ *	   lock, see idpf_psp_get_stats()
  * @keys_allocated: RX keys allocated
  * @psp_dev: the PSP device, see idpf_psp_register()
  * @caps: capabilities of @psp_dev
@@ -55,6 +58,17 @@ struct idpf_adapter_psp {
 	u8 generation;
 	u32 cp_gen;
 	bool cp_gen_valid;
+	struct idpf_psp_dev_stats {
+		u64 rx_packets;
+		u64 rx_bytes;
+		u64 rx_auth_fail;
+		u64 rx_error;
+		u64 rx_bad;
+		u64 tx_packets;
+		u64 tx_bytes;
+		u64 tx_error;
+		u64 tx_inv_sa;
+	} stats;
 	atomic_t keys_allocated;
 	struct psp_dev *psp_dev;
 	struct psp_dev_caps caps;
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
index 7be110ded7c9..cf4f6ee65fab 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.c
@@ -287,6 +287,58 @@ void idpf_psp_rotation_event(struct idpf_adapter *adapter,
 			     gen);
 }
 
+/**
+ * idpf_send_get_psp_stats - Send VIRTCHNL2_OP_GET_PSP_STATS
+ * @adapter: Driver specific private structure
+ * @stats: Output buffer for virtchnl2_psp_global_stats_response
+ *
+ * Request the common and add-on PSP statistics. Only the stat groups set in
+ * @stats->supported_stats are valid: a group is only reported as supported if
+ * it was requested and is present in the reply, which may leave out trailing
+ * groups that are not supported.
+ *
+ * Return: 0 on success, negative on failure.
+ */
+int idpf_send_get_psp_stats(struct idpf_adapter *adapter,
+			    struct virtchnl2_psp_global_stats_response *stats)
+{
+	struct libie_ctlq_xn_send_params xn_params = {
+		.chnl_opcode	= VIRTCHNL2_OP_GET_PSP_STATS,
+		.timeout_ms	= IDPF_VC_XN_DEFAULT_TIMEOUT_MSEC,
+	};
+	const u32 requested = VIRTCHNL2_PSP_STAT_COMMON | VIRTCHNL2_PSP_STAT_ADDON;
+	struct virtchnl2_psp_stats_request req = {
+		.requested_stats = cpu_to_le32(requested),
+	};
+	size_t reply_sz;
+	u32 supported;
+	int err;
+
+	err = idpf_send_mb_msg_stack(adapter, &xn_params, &req);
+	if (err)
+		return err;
+
+	reply_sz = xn_params.recv_mem.iov_len;
+	if (reply_sz < offsetof(typeof(*stats), common_stats)) {
+		err = -EIO;
+		goto release_rx;
+	}
+
+	memset(stats, 0, sizeof(*stats));
+	memcpy(stats, xn_params.recv_mem.iov_base, min(reply_sz, sizeof(*stats)));
+
+	supported = le32_to_cpu(stats->supported_stats) & requested;
+	if (reply_sz < offsetofend(typeof(*stats), common_stats))
+		supported &= ~VIRTCHNL2_PSP_STAT_COMMON;
+	if (reply_sz < offsetofend(typeof(*stats), addon_stats))
+		supported &= ~VIRTCHNL2_PSP_STAT_ADDON;
+	stats->supported_stats = cpu_to_le32(supported);
+
+release_rx:
+	libie_ctlq_release_rx_buf(&xn_params.recv_mem);
+	return err;
+}
+
 /**
  * idpf_psp_recv_late_reply - Handle a late reply to a PSP request
  * @adapter: Driver specific private structure
diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
index c8a92baf85d0..6e7df5c797f2 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
+++ b/drivers/net/ethernet/intel/idpf/idpf_psp_virtchnl.h
@@ -14,5 +14,7 @@ int idpf_send_get_psp_caps(struct idpf_adapter *adapter,
 int idpf_send_allocate_psp_key(struct idpf_adapter *adapter,
 			       struct idpf_psp_rx_key *key);
 int idpf_psp_rotation_request(struct idpf_adapter *adapter, u32 *cp_gen);
+int idpf_send_get_psp_stats(struct idpf_adapter *adapter,
+			    struct virtchnl2_psp_global_stats_response *stats);
 
 #endif /* !_IDPF_PSP_VIRTCHNL_H_ */
diff --git a/include/linux/net/intel/virtchnl2.h b/include/linux/net/intel/virtchnl2.h
index 9edaa9dfb3fa..d0094d58b329 100644
--- a/include/linux/net/intel/virtchnl2.h
+++ b/include/linux/net/intel/virtchnl2.h
@@ -89,6 +89,7 @@ enum virtchnl2_op {
 	VIRTCHNL2_OP_PSP_ROTATE_KEYGEN_REQUEST		= 563,
 	VIRTCHNL2_OP_CRYPTO_GET_CAPS			= 564,
 	VIRTCHNL2_OP_PSP_GET_CAPS			= 565,
+	VIRTCHNL2_OP_GET_PSP_STATS			= 566,
 };
 
 /**
@@ -2038,4 +2039,78 @@ struct virtchnl2_psp_rotation_event {
 };
 VIRTCHNL2_CHECK_STRUCT_LEN(32, virtchnl2_psp_rotation_event);
 
+enum virtchnl2_psp_stats_type {
+	VIRTCHNL2_PSP_STAT_COMMON	= BIT(0),
+	VIRTCHNL2_PSP_STAT_ADDON	= BIT(1),
+};
+
+/**
+ * struct virtchnl2_psp_stats_request - PSP global stats request
+ * @requested_stats: Bitmask of requested stats (enum virtchnl2_psp_stats_type)
+ * @pad: Reserved/padding
+ *
+ * Stat groups that are not requested are not supported in the response.
+ */
+struct virtchnl2_psp_stats_request {
+	__le32 requested_stats;
+	u8 pad[4];
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(8, virtchnl2_psp_stats_request);
+
+/**
+ * struct virtchnl2_psp_common_stats - PSP common stats
+ * @rx_decrypted_packets: Number of RX decrypted packets
+ * @rx_decrypted_bytes: Number of RX decrypted bytes
+ * @rx_auth_failures: Number of RX auth failures
+ * @rx_misc_errors: Number of RX misc errors
+ * @rx_bad_packets: Number of RX bad packets
+ * @pad1: Reserved/padding
+ * @tx_encrypted_packets: Number of TX encrypted packets
+ * @tx_encrypted_bytes: Number of TX encrypted bytes
+ * @tx_misc_errors: Number of TX misc errors
+ * @tx_bad_packets: Number of TX bad packets
+ */
+struct virtchnl2_psp_common_stats {
+	__le64 rx_decrypted_packets;
+	__le64 rx_decrypted_bytes;
+	__le32 rx_auth_failures;
+	__le32 rx_misc_errors;
+	__le32 rx_bad_packets;
+	u8 pad1[4];
+	__le64 tx_encrypted_packets;
+	__le64 tx_encrypted_bytes;
+	__le32 tx_misc_errors;
+	__le32 tx_bad_packets;
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(56, virtchnl2_psp_common_stats);
+
+/**
+ * struct virtchnl2_psp_addon_stats - PSP global addon stats
+ * @tx_inv_sa_packets: Number of TX invalid SA packets
+ * @pad: Reserved/padding
+ */
+struct virtchnl2_psp_addon_stats {
+	__le32 tx_inv_sa_packets;
+	u8 pad[4];
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(8, virtchnl2_psp_addon_stats);
+
+/**
+ * struct virtchnl2_psp_global_stats_response - PSP global stats response
+ * @supported_stats: Bitmask of supported stats returned
+ * @pad1: Reserved/padding
+ * @common_stats: Common stats structure
+ * @addon_stats: Addon stats structure
+ *
+ * An unsupported stat group followed by a supported one is zero-filled,
+ * trailing unsupported stat groups may be left out of the response.
+ */
+struct virtchnl2_psp_global_stats_response {
+	__le32 supported_stats;
+	u8 pad1[4];
+	struct virtchnl2_psp_common_stats common_stats;
+	struct virtchnl2_psp_addon_stats addon_stats;
+};
+VIRTCHNL2_CHECK_STRUCT_LEN(72, virtchnl2_psp_global_stats_response);
+
 #endif /* _VIRTCHNL_2_H_ */
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

