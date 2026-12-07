Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 601BD606A321
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 02:52:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Q2Kdv7hu;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=Iu+ucnfH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 429DE40682;
	Mon,  7 Dec 2026 02:52:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id FzYBSDYZ_aY6; Mon,  7 Dec 2026 02:52:58 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 933A040688
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796611978;
	b=YpceQzP28OYqC1L/GE1QSolUjDLCbKy3mtmEZzQMVtf0UdphaDrNY/mUn9XwMNOla2+W
	 OUOwPKFhOoBVW1vlZ55PwZn/VljooVvXICndfkFkMkpMF6A5VfeyKodI0YaJ10zdDtcJk
	 t3UtxAnrtzB7aedPqhJdZ4boFiBgpS/czVBr8AvajdcqeSDTbaoe8jlcyBieDthBRPswj
	 5uzsOzKalTSOnxdzN/JDBjW3IiaPTRulRLs/Pd/mzR9Q5kD5L7G/dXHJP96F+bPNcKY9D
	 zvQ8oaqDNMLyeV8orX4ESW1n4TkIbs6Q4Ouf5+h8IKLHvSANrWKiaprQKbNcl1VEWag==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796611978;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=nHNkm6YkALtEEySuMGe1ZGawlk1RWvm31KSnVYp7aIs=;
	b=Osp4S20BZXT7QFCLsqXyykG6ptNJBCOpnLVa80o7lSj4VUIGRJ/p6m//aJoi7Qm6QDLw
	 xT9EKEiBhoklCfFDTjDO2O9da/SBvDM3nh7/XAuDu6rOWOl6EVFeNYjQO+5WuUfr+9W27
	 69K0XsFd/8cw/8MtHPX66CwJIgxnxtRYZvxSNbHA6qjzOgV6Ji/r3IaIMqzRE2Kk/2oTk
	 ZmJJrdhM3/NExIv91hZwzUZGAGQ+mQIAO/fT2/3Xnax7lP2UTYrFUxfaMxhYtwvR9OgsY
	 8t0N0/UfKNcGTj/+9esAyW3ojNdXl+6E5sgcqKEgFBaGXKJdMMLgzI0KiglPRHvE7AA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796611978;
	bh=nHNkm6YkALtEEySuMGe1ZGawlk1RWvm31KSnVYp7aIs=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Q2Kdv7hu7R1s/oziFdzcRSQWrMIXKc7Si/5m62UACPCk0RjkGtI4IqwBHr5EksDms
	 hSNrN7SOBeZrxqpDZE6UvoEtCSihibOYqI+pKqor2CJPImLN+CUwM3FbeOMgiqdjP9
	 8eeidXh6sOAlvRTM97OcQhi5SWpBbJjKt1mFANzTFVkAfGIvezcDaPWmJrpAKAAgf3
	 HBeElATyQmwmxb96Nmr681ECGv8RTUiLxrO890cQSBOfbbxuMtiLG02K9aYdiQHYNp
	 DrRzG+XSwjz2GLMD/M2anAzDjHBK7TVy7ll319n1SARuOTPnvQ5UpBgvmyOfliEvCH
	 61BAWOPtehbew==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 933A040688;
	Mon,  7 Dec 2026 02:52:58 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id C844AB6C
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 02:52:56 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id B9EFC80F6C
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 02:52:56 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 8KLtGmpLz00E for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 02:52:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 24C9980EC6
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1045"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1045; helo=mail-pj1-x1045.google.com;
 envelope-from=3hh8wawykd30lvojzvhpphmf.dpnjoufm-xjsfe-mbomjtut.ptvptm.psh@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=Iu+ucnfH
Received: from mail-pj1-x1045.google.com (mail-pj1-x1045.google.com
 [IPv6:2607:f8b0:4864:20::1045])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 24C9980EC6
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 02:52:55 +0000 (UTC)
Received: by mail-pj1-x1045.google.com with SMTP id
 98e67ed59e1d1-3b3a74ee77fso1541001a91.0
 for <intel-wired-lan@lists.osuosl.org>; Sun, 06 Dec 2026 18:52:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796611975; x=1797216775; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=nHNkm6YkALtEEySuMGe1ZGawlk1RWvm31KSnVYp7aIs=;
 b=Iu+ucnfHzsYTj0+oHqRk6/Y7MmND4MD4CIcIULHcPOv6C7zKWZyZ9ns+JpUyGVh1p0
 zRNVBsI6MiplrD+0TDq9IbxULSEhobWhjjUQhWFae0XNYmvg0hAW5NRDAyNecMuxNTtU
 LJHH1uWDmW4qX8K633XM0/7byr4dtf5D4UAwVGPFnuba5rMLSQ2H8jugWqQpTvQ3eoY+
 6Ex0VvnrsR8u305Jc9VcweMwaLRnk1Vvz92lDnvP2rsgkkVKP6B/qGYMrg51v/MHtsD+
 pMzoEZL4WZdnqVmHen/7vzACrAh1QlyZFGQ6WTn2/9Ws1zNEvlFngzWerpIgXRsWlpm0
 UA8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796611975; x=1797216775;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=nHNkm6YkALtEEySuMGe1ZGawlk1RWvm31KSnVYp7aIs=;
 b=TkOtZ4tS6h1xayss5FjLUS7drV+k/HqHsSXZSf0MChjtLKJ04/2HopCoaB7+79Z+bx
 Lc8e2d9zIQZTAnyY6BAf8aWUcuxzv2vXhYL12wVTz7q5MbRrAzajLcFA/GQYo8KLNyk2
 MnFrp+xDFJ8mjm5Sie8R5vMsQfKlXsXNy1cwdjK+Z7hW9hANB1Xcpl+WKCoWEBjmunnB
 AHhRiU0Po7ytN/B2bgrkz3URxkAqI0uE4XhOD9CXFo3S7d2HqM/EOs5TdJqjGF3eDeG5
 igCNvS4XYpV9eChW5S9PYEHp30Sg/AAFR3hKRpEZOtLNoZNaGTNMlJCYcJ++XvSkLN8N
 DoYg==
X-Forwarded-Encrypted: i=1;
 AL+hErHZhQ69ImOu5KXjm6g1oTq+0ZX95Y0ofZX2Yg9K9rcKqiEQxkRoJz2AZWN/o8577S/5wJA/kbzHiSlhwpFan/8=@lists.osuosl.org
X-Gm-Message-State: AB4q+uHrulb20vjF7gSVpnSnT/7GC7/fueEb38KsDXxbVaNtnXbE0Cw1
 kvPlD9m8rnjun6gA9VgWMj8Rbuh69L9PZVajr2HFLb0OJssyjvF/n2lz3GIkQQetkg3i5Ilztt5
 Oorupaw==
X-Received: from pjxg4.prod.google.com ([2002:a17:90a:dac4:b0:3b5:c5d2:eed5])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:3909:b0:3b0:ae41:2711
 with SMTP id 98e67ed59e1d1-3b5e063ee26mr7875829a91.24.1796611974929; Sun, 06
 Dec 2026 18:52:54 -0800 (PST)
Date: Mon,  7 Dec 2026 11:52:38 +0900
In-Reply-To: <20261207025251.1774574-1-kuniyu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261207025251.1774574-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261207025251.1774574-3-kuniyu@google.com>
Subject: [PATCH v2 iwl-net 2/2] idpf: Linearise headers and fix segments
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT,
	USER_IN_DEF_DKIM_WL autolearn=ham autolearn_force=no version=4.0.1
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
index 615e342a207e..1193f55b520c 100644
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
2.56.1.915.g69d5ec7298-goog

