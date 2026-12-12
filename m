Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C21B606A31D
	for <intel-wired-lan@archiver.kernel.org>; Sat, 12 Dec 2026 02:40:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=DNhJ7xUH;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g9pFF3Qw
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2F38C80F70;
	Sat, 12 Dec 2026 02:40:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FL0czucwRi40; Sat, 12 Dec 2026 02:40:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 96C2A812C9
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797043251;
	b=V02+cGl3jo0UQtMeiJk7Z9FJ3mGsPgDTDsurXTwSp1mqQtpjBMnzUrr+68f+THTvD+mE
	 VjqY+QDaEwAmflUHnraHdP7NP4oK9pBixSmJH+qyDdEcRVlzi4zS5RmkpLw1kGdzmfiNk
	 oijAag8LlkfIobcBYhrQHNk2dBMUUUdkUYELEGWVqr1K44tT5RkIPBDjfYSb5ZSyWhauk
	 drPrOBn1xYjnnwAClQu6GilPhO3K7hW1G0lPJm9Z2lCBU0pvyDf5hSjTfdmnXn65QfpG3
	 CLyhSaogAxDFT0C84dREEO5laFcE4njEZiqGtqL2gBQlwHD8VdhJsAa7VbgXB2ZuCLw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797043251;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=iwGGXlO3yb06Ojj+Ow1RuI2NeC5HKkoOyfPyO+OrE1U=;
	b=FfiKkDLpDgkbP7OYIiCtWdvJ/mGej+hVU/xub3g+LknYuKbD4Btq/wNipNqqVHmGTAbO
	 kSuU7yX94icTVyTGEKPAr4M6Uo8k8EzXJZH0YPDrJsumHaakDnkQTbHKd8JSNUybfnqIE
	 o56W7/yIjTvQ2Vu2AYrtZbTzS62aAognLPZzG5fSy3wtl/rugYrygtoIYlcWC0zyBaYP6
	 JJVRDxAtMLrmCnV3ieMk8+uliEESyRd2qiGBCYtNeMvuSEvSurfx2/nwuWtKY0b7ynYTD
	 DydyxGuV4ZbuSA+/RtE7iRbotAIMwj3HmZvgZmruttLJIkC7hoLFXuXr4I9zVkDp/4A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=g9pFF3Qw;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797043251;
	bh=iwGGXlO3yb06Ojj+Ow1RuI2NeC5HKkoOyfPyO+OrE1U=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=DNhJ7xUHGLOr4u+hqyKFugg5dYCoiagIy85e9MlDU/JAq3pTkhFM617wkg+62Dhez
	 nDM96f1gaG2fhPcOh/sQg2Ao2Y7MvhNAerNzVFth5S9/1g2NlxX0ttM/RyaEnOf0f8
	 2ULHEJ52jruznIHTVwi4mGPFML+sVtouBm6nDks+AkhGuY4XoR1aHtX43DptGD2H0p
	 UIvXUz+fvFe6m95kub3qA3XG0+LMcyXikFGp/xEa2whqoyrhLe6299NfVg//hbTLmq
	 42ylE3SvSQ91lJgwriuDfhICbl4X+7rPW1/vMoMnDo5B8RW2JjqT8e3/bQN8SMjOOC
	 i+7Anmo/SsGFg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 96C2A812C9;
	Sat, 12 Dec 2026 02:40:51 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id E34B636A
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:40:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id D4787812C9
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:40:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id LjY-CVrWh2pP for <intel-wired-lan@lists.osuosl.org>;
 Sat, 12 Dec 2026 02:40:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 404F280F70
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1048"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1048; helo=mail-pj1-x1048.google.com;
 envelope-from=3l7qcawykd2oscvqgcowwotm.kwuqvbmt-eqzml-tivtqaba.wacwat.wzo@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (2048-bit key) header.d=google.com header.i=@google.com
 header.a=rsa-sha256 header.s=20260707 header.b=g9pFF3Qw
Received: from mail-pj1-x1048.google.com (mail-pj1-x1048.google.com
 [IPv6:2607:f8b0:4864:20::1048])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 404F280F70
 for <intel-wired-lan@lists.osuosl.org>; Sat, 12 Dec 2026 02:40:48 +0000 (UTC)
Received: by mail-pj1-x1048.google.com with SMTP id
 98e67ed59e1d1-3b539019e1aso1449883a91.0
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 18:40:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1797043247; x=1797648047; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=iwGGXlO3yb06Ojj+Ow1RuI2NeC5HKkoOyfPyO+OrE1U=;
 b=g9pFF3QwSn9KlQnSvMP1PMCOyjIZNzlQ2ZV1jzKhafhoxofYrDXaSka4wppWgCSXt4
 zo2ezFjqYG8AiRJ4H4lBElVMuRUIvY8YPehKDWj+jNkuVtTaspPKStmLcUS+ZNhqJrQS
 FK+C7LeVVxaFJiYGKgd9ntaJqL4TJl1bzpJ+rQ/Q+LwO02cN1s4mhskQTliRN0emuFoQ
 YbvD6vCbziQzsO6edvmjNvPid/t6fBiQ32Q7mB5KpcYO4deAYRRHB6bvfTke8eOrFwkW
 Fl/2EbOfOzq5YnuCcbXnBjDEazU0D+hQA4qtj1XMCW2/mSdQErcmfappYjgw4eBeDFvw
 5HTw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797043247; x=1797648047;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=iwGGXlO3yb06Ojj+Ow1RuI2NeC5HKkoOyfPyO+OrE1U=;
 b=gQa4WtvyUIRA8AyfzMXJ7qmvWFjjU8jdKon0/1EdyPHtZduELGP1eZXWiU08UyecSN
 pDN+j74TiX8wWttLFxVHCLUQVxN+zNEedshtAYmd+YKGQSWGybCCJhbn4aboM5Op2L41
 ox16gUz9ZMVA91CJMpTaWwuZ94VabH7Jb+5UQXfMgWcumOw4iGlocn0KocDWpN8mzwP0
 VZhBK2ecQKVfFsQi0l9Myms6898XFepNuic6TH96X30jSo6Kpmo0hkP5wzjBQgiTLUnj
 GrcEhhxeY6oycbZdmUpeCVnueu6LRseBg6lWEFqRyRsMuZRKjJOIjkPidZnhpGH9Znk5
 LNOg==
X-Forwarded-Encrypted: i=1;
 AL+hErH56khXkef7wp4EQTSwzivqk/5z24JI5CwvnO/Zi/OtNrHfyt+oVm+sKx8F11nYdEXINr3hOX0X9+dY+MB3nwU=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHUN6J/F9DT8dwONMpRUAC2EKaskPcwSdrzloPl7N8CBTRAW3RY
 2Q6Vv2Is59xaAhpxgy4miy99OFW9NzP13oIIriywLA7/Z270mXLX4v5y7uy4p381Au/uQAnnfMw
 d/bsOJw==
X-Received: from pjje6.prod.google.com ([2002:a17:90a:6306:b0:3b4:119b:5835])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4b8d:b0:3b5:29e:11a1
 with SMTP id 98e67ed59e1d1-3b8ba803ab0mr4145440a91.53.1797043247258; Fri, 11
 Dec 2026 18:40:47 -0800 (PST)
Date: Sat, 12 Dec 2026 11:40:31 +0900
In-Reply-To: <20261212024044.658783-1-kuniyu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261212024044.658783-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.987.g2ec0ab4260-goog
Message-ID: <20261212024044.658783-3-kuniyu@google.com>
Subject: [PATCH v3 iwl-net 2/2] idpf: Linearise headers and fix segments
 calculation in idpf_rx_rsc().
From: Kuniyuki Iwashima <kuniyu@google.com>
To: Alexander Lobakin <aleksander.lobakin@intel.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>
Cc: Madhu Chittim <madhu.chittim@intel.com>,
 Phani Burra <phani.r.burra@intel.com>, 
 Sridhar Samudrala <sridhar.samudrala@intel.com>,
 Brian Vazquez <brianvv@google.com>, 
 David Decotigny <decot@google.com>, Li Li <boolli@google.com>, 
 Kuniyuki Iwashima <kuniyu@google.com>, Kuniyuki Iwashima <kuni1840@gmail.com>,
 intel-wired-lan@lists.osuosl.org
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
X-Spam-Status: No, score=-26.8 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT,USER_IN_DEF_DKIM_WL
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

idpf_rx_rsc() accesses ip_hdr(), ipv6_hdr(), and tcp_hdr() directly
without ensuring the L3 and L4 headers are pulled into the linear data
area, which can fail when idpf_rx_hsplit_wa() only copies ETH_HLEN.

It also computes rsc_segments from skb->data_len instead of the TCP
payload length, omitting bytes in the linear head and miscounting when
TCP options are present.

Let's pull the IP and TCP headers (including TCP options) in
idpf_rx_rsc() and compute rsc_segments from the TCP payload length.

Fixes: 3a8845af66ed ("idpf: add RX splitq napi poll support")
Signed-off-by: Kuniyuki Iwashima <kuniyu@google.com>
---
 drivers/net/ethernet/intel/idpf/idpf_txrx.c | 37 ++++++++++++---------
 1 file changed, 22 insertions(+), 15 deletions(-)

diff --git a/drivers/net/ethernet/intel/idpf/idpf_txrx.c b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
index 4f4c7b488b6e..5e138926118d 100644
--- a/drivers/net/ethernet/intel/idpf/idpf_txrx.c
+++ b/drivers/net/ethernet/intel/idpf/idpf_txrx.c
@@ -3393,10 +3393,10 @@ static int idpf_rx_rsc(struct idpf_rx_queue *rxq, struct sk_buff *skb,
 		       const struct virtchnl2_rx_flex_desc_adv_nic_3 *rx_desc,
 		       struct libeth_rx_pt decoded)
 {
+	u16 l3_start = 0, l4_start;
 	u16 rsc_segments, rsc_seg_len;
-	u16 l3_start = 0;
 	bool ipv4, ipv6;
-	int len;
+	u32 thlen, len;
 
 	if (unlikely(libeth_rx_pt_get_ip_ver(decoded) ==
 		     LIBETH_RX_PT_OUTER_L2))
@@ -3412,34 +3412,41 @@ static int idpf_rx_rsc(struct idpf_rx_queue *rxq, struct sk_buff *skb,
 	if (unlikely(!(ipv4 ^ ipv6)))
 		return -EINVAL;
 
-	rsc_segments = DIV_ROUND_UP(skb->data_len, rsc_seg_len);
-
-	NAPI_GRO_CB(skb)->count = rsc_segments;
-	skb_shinfo(skb)->gso_size = rsc_seg_len;
-
 	if (unlikely(eth_type_vlan(skb->protocol)))
 		l3_start = VLAN_HLEN;
 
+	l4_start = l3_start + (ipv4 ? sizeof(struct iphdr) :
+				      sizeof(struct ipv6hdr));
+	if (unlikely(!pskb_may_pull(skb, l4_start + sizeof(struct tcphdr))))
+		return -EINVAL;
+
 	skb_set_network_header(skb, l3_start);
+	skb_set_transport_header(skb, l4_start);
+
+	thlen = tcp_hdrlen(skb);
+	if (unlikely(thlen < sizeof(struct tcphdr) ||
+		     !pskb_may_pull(skb, l4_start + thlen)))
+		return -EINVAL;
+
+	len = skb->len - l4_start;
+	if (unlikely(len <= thlen))
+		return -EINVAL;
+
+	rsc_segments = DIV_ROUND_UP(len - thlen, rsc_seg_len);
+
+	NAPI_GRO_CB(skb)->count = rsc_segments;
+	skb_shinfo(skb)->gso_size = rsc_seg_len;
 
 	if (ipv4) {
 		struct iphdr *ipv4h = ip_hdr(skb);
 
 		skb_shinfo(skb)->gso_type = SKB_GSO_TCPV4;
-
-		/* Reset and set transport header offset in skb */
-		skb_set_transport_header(skb, l3_start + sizeof(struct iphdr));
-		len = skb->len - skb_transport_offset(skb);
-
-		/* Compute the TCP pseudo header checksum*/
 		tcp_hdr(skb)->check =
 			~tcp_v4_check(len, ipv4h->saddr, ipv4h->daddr, 0);
 	} else {
 		struct ipv6hdr *ipv6h = ipv6_hdr(skb);
 
 		skb_shinfo(skb)->gso_type = SKB_GSO_TCPV6;
-		skb_set_transport_header(skb, l3_start + sizeof(struct ipv6hdr));
-		len = skb->len - skb_transport_offset(skb);
 		tcp_hdr(skb)->check =
 			~tcp_v6_check(len, &ipv6h->saddr, &ipv6h->daddr, 0);
 	}
-- 
2.56.1.987.g2ec0ab4260-goog

