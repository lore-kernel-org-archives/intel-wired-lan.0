Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4A79606A322
	for <intel-wired-lan@archiver.kernel.org>; Sat,  5 Dec 2026 12:43:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=Sz+CLRAD;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TPJRnn2I
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id B5CA080DBD;
	Sat,  5 Dec 2026 12:43:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id R0eKKpc4ieW1; Sat,  5 Dec 2026 12:43:27 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1958980C64
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796474607;
	b=ewxx20FgUI7keiwfQWraA0B3HTYRwYTw659vP3SvuChLd9LnxAF6ULqgOE8AxWTBZKPz
	 ARq/GGraab33DXr/GIH5M4GAxKlPZfNnFrHyszeo8ZC7urqkVt7S4+x+s+MNGSyJsgJes
	 Bs2XRE9QQw4cq8QWXdULAVk4RQuLniUwKl4cIe+lD1SHIsDqSE8XmPD6SfCZt/0w/7Zuh
	 P4Xi3yWEXL/s6vsR3iG3UWGfbR0DW3FqtnVgBAW+86/R3ZJFHJJHVRIouGwrZvamesblP
	 75Xg6oi6CzrHh8y9otFaIYRR7ebdWEiz0JAE7lFHIid/K1vMrs0PLL+Mz+CvSdT71kw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796474607;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=rKTYsyXzOyCEaJTYwTP4NWvYaBC7MN+vMiHocG9Wgz8=;
	b=Op8kI5V+XXbLxwRXam+LCxxrjutBTXk04Hwdii5mW53n4EXx5eeT0XLbmX1Q3LGP3AYz
	 KQXjgLiGVOw/d44mt4dAtX1vZZ4Z85AnJfJsUGkvh/88AWEhmhmloyJ3RJGreSYKtTUl9
	 AO9Hso1D+1hVfFHxDCW/eaMfzTb6s/XVOKmkD40v1dwghoRv3PRIGSncHXoqCSsQUuYh6
	 TGK29xhiV3diX1X+RvpBDkpiqXmC155XM8niqDJvBXy0LWIJyYvyXH6Dq2QYRIqwT22J1
	 3mzpLDthe6KxUvH0qFX/UQWqW5BBq9SFEqQLP0TJK6SltuZmIcBCtLLlZg7WxCEtgWg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TPJRnn2I;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796474607;
	bh=rKTYsyXzOyCEaJTYwTP4NWvYaBC7MN+vMiHocG9Wgz8=;
	h=Date:In-Reply-To:References:Subject:From:To:Cc:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=Sz+CLRADRSzZdKVudgbQjJYb4/449T5aa2fnmVbQknaLWiVdAhCwtuzU0UyQpiQug
	 ydkNAPhT+/ZTagOIwbwd+AtYdlp9DjntNw515yoSFv3Mv3XZSu0KzjrCSLFkMazVxp
	 AaZG9ihIcLCIvk7EEMgzZeh4eJmHIeUBdpkwe7Zzy+IcQr28SE2PHd9aimhyTizQw/
	 ymiM8cQmtYFuQLYdu4vpyJpUkAw4OOA9Ej/Pw1584DGVEpFrhKpn3jSHAGJR2mfp8M
	 IU6SI9fu04W+StXzLggsNXV3sESwYxJf3xyeGxs7+2oCSjRzOQQ3Y1/SKvVN1GwYV8
	 BYPv8prAyjRRg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1958980C64;
	Sat,  5 Dec 2026 12:43:27 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 12D692BD
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 12:43:26 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id EC9B580C64
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 12:43:25 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id nDqXDcP-k_gk for <intel-wired-lan@lists.osuosl.org>;
 Sat,  5 Dec 2026 12:43:25 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 1A5F380C53
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1048"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1048; helo=mail-pj1-x1048.google.com;
 envelope-from=36gyuawykd6crbupfbnvvnsl.jvtpuals-dpylk-shuspzaz.vzbvzs.vyn@flex--kuniyu.bounces.google.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=google.com header.i=@google.com header.a=rsa-sha256
 header.s=20260707 header.b=TPJRnn2I
Received: from mail-pj1-x1048.google.com (mail-pj1-x1048.google.com
 [IPv6:2607:f8b0:4864:20::1048])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 1A5F380C53
 for <intel-wired-lan@lists.osuosl.org>; Sat,  5 Dec 2026 12:43:24 +0000 (UTC)
Received: by mail-pj1-x1048.google.com with SMTP id
 98e67ed59e1d1-3b44bcdb096so1916808a91.2
 for <intel-wired-lan@lists.osuosl.org>; Sat, 05 Dec 2026 04:43:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=google.com; s=20260707; t=1796474603; x=1797079403; darn=lists.osuosl.org;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=rKTYsyXzOyCEaJTYwTP4NWvYaBC7MN+vMiHocG9Wgz8=;
 b=TPJRnn2IUO9xCgQ3sg88PLXL1r7pSfWk6fhA/rdiw+B3aJblIAGTcnFkod57MASU+8
 GeDzJ5R/y7+iWDOCqgAmaeEyjRzFe74oKlacxhGE7BfHwIWX/74+Z187vtQatcC+Uauh
 8+6agbmlALhXB72E1N217h3tZ/qqz2UEoYk0MdG5I0oJ1NlHhjdPk1LPTDt8buGsWQ+f
 tgTfaFU+NCPf4INn14qJ07jGds6L2G45p35p0wlvLx0iwXLQcKpEdOjPaTsbMp/cpm5o
 mn4HBcFq5GBUzJ65uJXc3KvDWmnAc3ZM8QuOVOukRG0vsVROGg4cpUB/sqUt69GC+cGm
 iA2w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796474603; x=1797079403;
 h=content-type:cc:to:from:subject:message-id:references:mime-version
 :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=rKTYsyXzOyCEaJTYwTP4NWvYaBC7MN+vMiHocG9Wgz8=;
 b=B3By0OJuKTSCtKcwAb7VPqdD1PbPYOLAsLSFoy4+QmOt7F1POTiX8HruMGmCHnyF1f
 KNCeJBCuf4CTs2oTkayvdfWUd68sfDl4/BjZsQLWnPWvJ1iDUuMYdn7BCW8jBrnfcL0F
 kQDRhnTejxvjRk624hw5MyERse/By4p9UX4GTXcVHJWb8LwMqyKJidREjWV5Z2boJRQt
 RxcjCwbSM9XoiIuHkJN/LBYmgFoJ9YYnHnDMD9NMFiWqQ9TDJXI18SvU4m30Hl7ozZTS
 kQbPCrE8RQ37LQoMLZAcus+0ZjhR72OCDIdp0JGUO691Ld4xvCHd8jQYBN4oUg46/LlD
 GShQ==
X-Forwarded-Encrypted: i=1;
 AL+hErFDa1JlFqm9IwfKhXi9QuVLVTa+OD5+0v+bCDttbO02RV+vz2BDp2lsHZ7Nk/40JPoqagDxXX4nKiz+/rKtZeo=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGgTdTEbwDv00Z9B8p3ydyjN3BCVPRKk8UZrcRlWV+Iear/rFjZ
 QcH8n29MvPis59Kh1EcQcKEHi0Iwl4cS11ruLV9isdaNl79QRS6CyCcZi+irHt93CDHfcqWeFBv
 Cq9JOgA==
X-Received: from pjrn21.prod.google.com ([2002:a17:90a:b815:b0:3b4:1c0c:6864])
 (user=kuniyu job=prod-delivery.src-stubby-dispatcher) by
 2002:a17:90b:4a48:b0:3b4:409:f173
 with SMTP id 98e67ed59e1d1-3b5e054eff2mr4891743a91.5.1796474602960; Sat, 05
 Dec 2026 04:43:22 -0800 (PST)
Date: Sat,  5 Dec 2026 21:43:10 +0900
In-Reply-To: <20261205124319.2264197-1-kuniyu@google.com>
X-Archived-By: <archiver.kernel.org>
Mime-Version: 1.0
References: <20261205124319.2264197-1-kuniyu@google.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
Message-ID: <20261205124319.2264197-3-kuniyu@google.com>
Subject: [PATCH v1 iwl-net 2/2] idpf: Linearise headers and fix segments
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
X-Spam-Status: No, score=-26.6 required=3.0 tests=BAYES_00,DKIMWL_WL_MED,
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
index c4fc046b041a..555a87f45e32 100644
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

