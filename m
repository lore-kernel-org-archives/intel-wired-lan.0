Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1842606A31A
	for <intel-wired-lan@archiver.kernel.org>; Sun, 27 Dec 2026 13:31:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=XD1CAK84;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WL0JI8Ch
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id AE099404DC;
	Sun, 27 Dec 2026 13:31:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id ewRLDGYvLM-L; Sun, 27 Dec 2026 13:31:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 9E7CF404DE
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798378310;
	b=IfDpf5r7RKdUiXTD7vGPCGi/YkBzjWwZ7azn6MZuebRDiWu4Np6fNfd30rCC/8Cysg9r
	 KSdgsPOTUMu4meWC+Dm9ITpMZpB7RHpNM5olbNcZkDpYZCom+lmFWp8UvFmYIETUe33UB
	 LVH13dq+nXdJ4XECA80z98tkrpOn0q97eqgo6c5whjEgAWmCUiPttN4kdrXlASVpkLElP
	 rbSuTaXRDhWUxfscTK/w6UHlChoVakoPSQWnWtab60EAUIh463RNgMki+KwcxCbvar7Zt
	 BtD2jW7MMNKfFUrcR5bRnOwuaHuqKM/8qkE15LpIncLNCplDMFCZbCxYu1E+k47FOIg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798378310;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=PDfMt03U2Pw2LSdpJG+Uv8D3Cgtg8jWHkgIIqq7syEg=;
	b=s1F45dqyoux9hi2VeLhU/6YKxvsBeqDzQtkxqOEUwlqilesYpQe0ZBRqmZ/t9bO5ln1W
	 CazBYc5F6cg5Rw6oLvUifqZC2xcvUTTqJd6YjHljI/CvVkIRik+C+oMdxkjzr2Op9JqIy
	 /ZtOKzXMKuLMgNbCMoFpiQgtrZz9YwAylcIbYMhjHb6vnwkQa7+SMDHq6QdGqc5YJ+hH/
	 6/ynv5scm/lLGBSgSG9pZFxn1nqI9laFc+MvSKs669TskZMOLyRBUi0Ku4NN5YvOosQA5
	 PIh3uUcwyElfArMguwhSfe6KPa3zWPRvMGWTHrYpJ/EZPVVPYA5Eago7asqiRvs8R6Q==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798378310;
	bh=PDfMt03U2Pw2LSdpJG+Uv8D3Cgtg8jWHkgIIqq7syEg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=XD1CAK8468oKV8ed6jTSvS+gclp2GOE0hIRE3dwpyNzeWAESPV3kAR7opH0l/49xG
	 +O8htv++t6+clViQHKyUgUvJX00jzdtkP8e46DCzMGSeFtD1FbV5u5mNKxAAr6qyT5
	 AWBpYX+g7DwRvWhxB5px65dNiy16WnQ44Q+85guDoGxKCxQopGodIfcDxHgvJ8FeVc
	 XfBj5V9lFZDAaPuafE/9b36mDmPIAoJyilXsOVoyrGIJSxaPVdNDuPPtLoaHkNA+P8
	 oPZbG1FMWGpaoEddSVqBby/lJZTaozK0+OL6zvvDbU5Lj2T9Y50EGGtr9IoOSZr6U9
	 7b+0Y5b7GlJLQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9E7CF404DE;
	Sun, 27 Dec 2026 13:31:50 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id BF400345
 for <intel-wired-lan@lists.osuosl.org>; Sat, 26 Dec 2026 03:26:17 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 9923C80A8C
 for <intel-wired-lan@lists.osuosl.org>; Sat, 26 Dec 2026 03:26:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id u_Il32DG7-5v for <intel-wired-lan@lists.osuosl.org>;
 Sat, 26 Dec 2026 03:26:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 81E8F80A89
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::631"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::631; helo=mail-pl1-x631.google.com;
 envelope-from=danishkhateeb03@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256
 header.s=20260707 header.b=WL0JI8Ch
Received: from mail-pl1-x631.google.com (mail-pl1-x631.google.com
 [IPv6:2607:f8b0:4864:20::631])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 81E8F80A89
 for <intel-wired-lan@lists.osuosl.org>; Sat, 26 Dec 2026 03:26:13 +0000 (UTC)
Received: by mail-pl1-x631.google.com with SMTP id
 d9443c01a7336-2f776e574d7so33913755ad.2
 for <intel-wired-lan@lists.osuosl.org>; Fri, 25 Dec 2026 19:26:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798255573; x=1798860373; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=PDfMt03U2Pw2LSdpJG+Uv8D3Cgtg8jWHkgIIqq7syEg=;
 b=WL0JI8ChvkSt6JdTJ/sN84r84OqvXWeP1ZxPn2LP+A7s7GHfQ7paKBmRchTC00Zoer
 b/32Hexqi9ZjfImVVnHe2HmxsbgMakd0DinTLLHtTQDB/VaCiabtp9dNX0MV2LuKPeIb
 OW7txJl3RztPQ5zRFwJN5hbzv0eodh3UCzAPvw8ZpbYPfgsxKutzcA3hSr5BYl3UG0S3
 i/ujgK31HeJjAxe5etf/K21KKXEXTibcitHP1mc/Nc577YFh4d9QKsd+9BPA3JwrJndz
 v/oh4k3CkAh4ehHgCaQnGxY2B616oJqPcy1IlzLDJQzfy++7GnDtAqnR+GGXuELndKPP
 albQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798255573; x=1798860373;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PDfMt03U2Pw2LSdpJG+Uv8D3Cgtg8jWHkgIIqq7syEg=;
 b=c368IYs7WCSNiPDZXAp6WjUJF7d3xFWYf+LUbNdCTywTDYYlV3RHG11kpWR2eMUEgK
 Yz1rJU4+hbvzE62Yy42YXkpDiAh59ccQzgtJEymPZevSRtNINRrHiTYULfQqnjVeW6x3
 Tsp8s+Q+kc7i59sbV3/kHe9X0uH9/dPss0hDco1ZKAluSke6eFXTH9qAVvKjIiwl9Fxu
 uJ1TRMz2YZFPXuiBd1A4Eotimx7uL1ydykGRBHAxn7BCdRS1amzBCnLDzooSlZ97Gjb0
 VNvrBAkQ94BjWcfiR2faHUUbbEeul9K9YLZt1h18yj7GlgSf34KPQYlEWY4loECfB+h2
 J8vg==
X-Forwarded-Encrypted: i=1;
 AL+hErHKJOIaB14uplKpiaJTXxfYlTZzc1x2pGwh7woPfRqcAp+QOqrdvyszNycxknPLmmQtID8YKz72Tg472K+/bmg=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGROEtPri0pQbwtSCY1RIMYgcKmuRASBvkRvTnaXA9NCG0BvJze
 hqNfWvuH1l8Ne8zewELGAYodfdPXUYQMDQbb7O84sAneYCky/s0mOYzd
X-Gm-Gg: AZFdTZeS0mGFKCvTWgzrd4pkfatDNm84fjmxXTrpwk08r9lC517VF4A0F+nvexAABpB
 fwYEaOTGLoTVD7Pktdha+0huobbmodXhuxIMn9tczpVPf5+uCgnlveh5zkNq4H+ixPJaygrM/OW
 mxp5+4ScCQ2hf7o2hFoh3wquTo9teMVkZqpeboruU7oq4vhtmiVpBrVMuZd4vsMQ3bGmhS9tQcX
 Pb58B2ymiCzXMae04xhZaeAqiuT/gky7/L/HnTQxV6To27ntzwnCDwHbjzXJjQ6ejLqr+fbVpTW
 nOkoN+RCZ1/KYdxMj6iCbTEKLHtuzhA+3gHS0JIomckciHeKWOd4o7iMd3Tm+Vsz5Ed92yFcZ3e
 4uoOMfvpG3s1VxIrTcPyWcbmdvMMb/NccHWyT0XmbyAsqsvX2TvpXixGPLcKRaI6fbSZ4mkX+2A
 wsC+7iL6GniZMFbWtMnPI4kD1P0HeQFGSSaIa/n2vgAqBt00O04mFiUHS//C1rDud5mA6Q8onVX
 NetJxi4l6TgC65yZ1id/GnJHhliLja6XEb3+AoMGSdKDRskavVFLxy8+Qdr13YdPNG2iU3F7hxT
 PzpnS03ZzDOwzP32k12+gm6jB0Jg2nYdSpa2znX4rg6Oxf/d8MgusqxYE7YpifpTwnFRFO+Y6yk
 +HmA+1hU8jbkYNHvR8ogYEu2U/RF9ToBByw==
X-Received: by 2002:a17:902:f550:b0:2f7:1c9f:1318 with SMTP id
 d9443c01a7336-2f77210de00mr128502215ad.16.1798255573242; 
 Fri, 25 Dec 2026 19:26:13 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
 by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-2f7882f4b09sm69666125ad.33.2026.12.25.19.26.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 25 Dec 2026 19:26:12 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willem de Bruijn <willemb@google.com>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Gal Pressman <gal@nvidia.com>,
 Alice Mikityanska <alice.kernel@fastmail.im>,
 Alexander Duyck <alexanderduyck@fb.com>,
 Daniel Zahka <daniel.zahka@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, Phan Son <sonunix@gmail.com>,
 kernel-team@meta.com, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, regressions@lists.linux.dev,
 Danish Khateeb <danishkhateeb03@gmail.com>, stable@vger.kernel.org
Subject: [PATCH net v2] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
Date: Sat, 26 Dec 2026 08:56:03 +0530
Message-ID: <20261226032603.36997-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Sun, 27 Dec 2026 13:31:48 +0000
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
X-Spam-Status: No, score=-16.1 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,FREEMAIL_FORGED_FROMDOMAIN,
	FREEMAIL_FROM,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UDP GSO packets sent through a tunnel such as VXLAN can arrive with a
wrong checksum and get dropped. The reporter sees this with QUIC from a
VM on a host with an ixgbe NIC.

The tunnel code and the drivers expect the checksum of a GSO_PARTIAL skb
to cover the whole skb, like for TCP. Since the commits below it only
covers one segment. Intel NICs and fbnic then send a wrong inner
checksum. For NICs that calculate that one themselves, the outer
checksum is wrong.

Cover the whole skb again, and use skb->len for the old length, since
uh->len can be the length of one segment. This also fixes nested
tunnels, and packets over 64K.

Only GSO_PARTIAL needs uh->len to be one segment, so go back to the full
length for other GSO skbs. mpnic relies on the changed checksum, so
adjust it too.

Fixes: 5f17ae0f595a ("udp: gso: Fix handling checksum in __udp_gso_segment")
Fixes: 78effd896eee ("udp: Fix UDP length on last GSO_PARTIAL segment")
Reported-by: Phan Son <sonunix@gmail.com>
Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    v2:
    - Always use skb->len for the old length, as suggested by Gal. This fixes
      nested tunnels.
    - Only set uh->len to one segment with GSO_PARTIAL. v1 broke the checksums
      of packets that are split because of their frag_list and then segmented
      again in software. Found by Sashiko.
    - Use 32 bit lengths for the checksum, for packets over 64K. Found by
      Sashiko.
    
    v1: https://lore.kernel.org/netdev/20261224105826.501365-1-danishkhateeb03@gmail.com/
    
    Gal: I didn't mean nested tunnels in the v1 notes, but VXLAN packets that
    a device passes on after GSO_PARTIAL, and that are then segmented again in
    software. Their outer checksum is still wrong, with and without this
    patch. I only saw that with a test driver.
    
    Son: Thanks for testing v1. The code has changed, so I didn't add your
    Tested-by. Could you test this version too?
    
    Tested with KASAN and igb in QEMU, changed to segment like the 82576
    datasheet describes. UDP GSO with 1200 byte segments, 2490 packets each:
    - VXLAN (IPv4 and IPv6), GRE with checksum, and from a bridged netns over
      VXLAN: all arrive, also when the NIC ignores the inner checksum from the
      driver.
    - VXLAN in VXLAN over veth, with tx-gso-partial on: 120 arrive before, all
      after.
    TCP over VXLAN and plain UDP still work, and udpgso.sh passes.
    
    The inner checksum that the TSO functions of ixgbe, i40e, ice, fbnic and
    mpnic prepare is correct in all five. I tested the frag_list and over 64K
    cases with skbs built in a test module.
    
    The mpnic part is only needed since its UDP segmentation offload was
    added (6617d7ba6ea8), so stable kernels don't need it.
    
    An LLM was used to help with this patch.

 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c |  7 +++---
 net/ipv4/udp_offload.c                       | 23 +++++++++++++++-----
 2 files changed, 21 insertions(+), 9 deletions(-)

diff --git a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
index c5b606e39090..b3ec16421b80 100644
--- a/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
+++ b/drivers/net/ethernet/meta/mpnic/mpnic_txrx.c
@@ -255,26 +255,25 @@ mpnic_tx_lso(struct mpnic_ring *ring, struct sk_buff *skb, __le64 *meta,
 	struct skb_shared_info *shinfo;
 	unsigned int l4len, hdrlen;
 	unsigned char *l4hdr;
+	__be16 payload_len;
 
 	if (skb_cow_head(skb, 0))
 		return true;
 
 	shinfo = skb_shinfo(skb);
 	l4hdr = skb_checksum_start(skb);
+	payload_len = cpu_to_be16(skb->len - skb_checksum_start_offset(skb));
 
 	if (hdrs->l4_type == MPNIC_TWD_L4_TYPE_TCP) {
 		struct tcphdr *tcph = (struct tcphdr *)l4hdr;
-		__be16 payload_len;
 
 		l4len = __tcp_hdrlen(tcph);
-		payload_len = cpu_to_be16(skb->len -
-					  skb_checksum_start_offset(skb));
 		csum_replace_by_diff(&tcph->check, (__force __wsum)payload_len);
 	} else {
 		struct udphdr *udph = (struct udphdr *)l4hdr;
 
 		l4len = sizeof(*udph);
-		csum_replace_by_diff(&udph->check, (__force __wsum)udph->len);
+		csum_replace_by_diff(&udph->check, (__force __wsum)payload_len);
 	}
 
 	*meta |= cpu_to_le64(FIELD_PREP(MPNIC_TWD_L4_HLEN, l4len / 4) |
diff --git a/net/ipv4/udp_offload.c b/net/ipv4/udp_offload.c
index 8c77f6f95fb1..efd69bf2836a 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -485,8 +485,9 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 	unsigned int sum_truesize = 0;
 	struct sk_buff *segs, *seg;
 	struct udphdr *uh;
-	unsigned int mss;
+	unsigned int mss, len;
 	bool copy_dtor;
+	__wsum partial;
 	__sum16 check;
 	int ret = 0;
 	u16 newlen;
@@ -545,6 +546,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 						  ip_hdr(gso_skb)->daddr, 0);
 	}
 
+	/* The checksum covers the whole skb, but after GSO_PARTIAL, uh->len is
+	 * the length of one segment.
+	 */
+	partial = csum_sub(csum_unfold(udp_hdr(gso_skb)->check),
+			   (__force __wsum)htonl(gso_skb->len));
+
 	skb_pull(gso_skb, sizeof(*uh));
 
 	/* clear destructor to avoid skb_segment assigning it to tail */
@@ -573,7 +580,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 
 	/* compute checksum adjustment based on old length versus new */
 	newlen = sizeof(*uh) + mss;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+	if (skb_is_gso(segs))
+		mss *= skb_shinfo(segs)->gso_segs;
+	len = sizeof(*uh) + mss;
+	if (!(skb_shinfo(segs)->gso_type & SKB_GSO_PARTIAL))
+		newlen = len;
+	check = ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
 
 	for (;;) {
 		if (copy_dtor) {
@@ -601,9 +613,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 	/* Unless skb fits perfectly as GSO_PARTIAL, the trailing
 	 * segment may not be full MSS, account for that in the checksum
 	 */
-	if (!skb_is_gso(seg))
-		newlen = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+	len = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
+	if (!(skb_shinfo(seg)->gso_type & SKB_GSO_PARTIAL))
+		newlen = len;
+	check = ~csum_fold(csum_add(partial, (__force __wsum)htonl(len)));
 
 	udp_set_len_short(uh, newlen);
 	uh->check = check;

base-commit: 4fce10a18a46651e1994b112e8fb44038d1c02b3
-- 
2.98.0

