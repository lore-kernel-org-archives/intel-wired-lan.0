Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7DC54606A31A
	for <intel-wired-lan@archiver.kernel.org>; Thu, 24 Dec 2026 13:57:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=NcyZdELg;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=aplEj8ry
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 5FECC8091C;
	Thu, 24 Dec 2026 13:57:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5ih4Hpbe3keh; Thu, 24 Dec 2026 13:57:16 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 2262980F2B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798120636;
	b=PYFuZVYILSI2XEi0r0fMPVl5W6XsA/2y51MfLrqMEyk8nPNIvKB+uVkKqIrnrWBjt6pY
	 MCCHJIOnYMMtz8/Ykm0toK+nHeMtXfw0fm/8yPDy5PnbKfMihpZxPwdq4M/TRUMbn56yS
	 BXhklUUIuaFljdQjTn+GfGYTBy07QMzv8RDNyLtD6KYavhzgVEf8/MkMJbbyiwD6t26aw
	 3oW3/oYhSqAn5aZn4c+O7OVlW+rzZZurJcbQmoUF8Z7A64DUclVct9TqXAjRz7yB7cAN3
	 nvoar6pKwRGVr9My5AK7YpXTo4uLnHoUFXx7w+nI97AP0PCeaBJLzBzgoWzQGc6biug==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798120636;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=hqR1Zc2DdGG2hc3pAHM/bJ0IrKLzsuoutzE8kdnb+Zg=;
	b=h7pLkksPAZ2AazrYcAZkq8WHeJP84nAqTWH3tEq0n7jMcH9XoiXfxYh1/Tosnhp43mXK
	 7lMJch+9B97SCZtNo01tEBDoII6+GgC3dZPbtoPTBCRF8jj8p4DgW5n9s+WR9REz8ZW2R
	 Q5IFS5IgXoGN7TSHnbR0ka4pKzijyaJU6/AXvy8BwONLW9EZMoVC72cEAS4TU2/e6IMDH
	 sx+iwRFaVjbM7mjloDXrjEv7bKEPzIfh0Or1Gqzt8Bomq31xC1EMZPfdJmrDHfV0B1LDf
	 Hjh0yjIlLY8G9gVjVM22Bwal7t5yTy+BpqdkyLf1RWu8PbfegSn61jq5NZ9esGgixkg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798120636;
	bh=hqR1Zc2DdGG2hc3pAHM/bJ0IrKLzsuoutzE8kdnb+Zg=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NcyZdELgWRtZfn4sftdAR0EJC1DqR/DJ9p+ZwUZiNhAF8rvO5aScv80JuyLW2jQsg
	 6KX5BtxFmMxJByIlaTrFRshhmezDdnXtv53H6J4llV9EUbOiWGH038NfXZqzdCl4kR
	 MBhM5ftywhKFAAwMOskujiytySveWRLambIVtTwOJxXuCthqrke0uIO2y82R//b6Vb
	 /Imq8J03mVRVcw219gRyfxk6y1fQdM2SUT09Ef8Ewbz9rZxKA4ZxatUTbUBQ+x5k56
	 m+ioBXTPGXpbxyTy9xW3OMwjfXmTZ+PAqR4I/LW79yOLHBdv0blKdaXPnQEF3IplAR
	 igm14Iu++XPUw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 2262980F2B;
	Thu, 24 Dec 2026 13:57:16 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id CD693330
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 10:58:40 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id BEF374008B
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 10:58:40 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 2se7DFfFJZx4 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 24 Dec 2026 10:58:40 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org C08AC405D4
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::52d"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::52d; helo=mail-pg1-x52d.google.com;
 envelope-from=danishkhateeb03@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=aplEj8ry
Received: from mail-pg1-x52d.google.com (mail-pg1-x52d.google.com
 [IPv6:2607:f8b0:4864:20::52d])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C08AC405D4
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 10:58:38 +0000 (UTC)
Received: by mail-pg1-x52d.google.com with SMTP id
 41be03b00d2f7-ce4444892a7so1110780a12.2
 for <intel-wired-lan@lists.osuosl.org>; Thu, 24 Dec 2026 02:58:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798109918; x=1798714718; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=hqR1Zc2DdGG2hc3pAHM/bJ0IrKLzsuoutzE8kdnb+Zg=;
 b=aplEj8ry7LVNeHJFVntGzqebg57cb61Xwwk3ictlJX40cu+kopbVdff+0LUAFI3dvD
 EyAIzMyS9Bqs/kN3tXF4nZrLAsIiXv3knbnJ3EtAtPzqGray9pcHIykcXUHxDxFdhLd+
 L3je2SBo+Hy4pEdzKapTVtYTYTHVq6eOBaarpSF+6TiACE0bAWvibMRomOrinsrQHKxg
 L5PFf3bBbY6iGoaHz1X2UJojPf7ZqsvhoJNH0cgeaekhUCmG6X2XVuDNok8Fo/GxkA/W
 9g2qvuMZoaqr0gHd53KR6lRnlK2kAFrKQLetyIx6CdxwjYWzI0qlzciZ6ieaehoQx6bd
 nYbw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798109918; x=1798714718;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=hqR1Zc2DdGG2hc3pAHM/bJ0IrKLzsuoutzE8kdnb+Zg=;
 b=Aw6/FmedagvwDifYsYE7QRReTmBnBxt/8HrzO92Qj8VlLOfyPl6iYW9YUNaZyGH5Bc
 vtchLqeU0V73XxUfwsHosfXPyWNl3yDX6ojz8+KGNxCSIHnMNmkbQg33vflhi8ohin+F
 g3SkUvL7ku5RKLQivkITNF1UMb4ywG//qk1ned5vjooupu67S8bKE6gPfF7pY/VXXsiu
 NHVslASQ2+kAPYDN/NONLPrAtlYlGFJnbniorW1yinJcXNPf8OtBztKzjrmDaK5AtZ+y
 pDT5rjchEd5mOir5CC+Vg/GNSAOJSNn+jWQ1sfXi6iRtXw9t6f2r3Nn2xbdkm/+2Gtio
 EHHA==
X-Forwarded-Encrypted: i=1;
 AL+hErFcqjlZHL0jQwbsylIOEMyQ6udob3mFLaeqUKyq6yFo2XQTmxn5syWXKZuyj20XAdJEWCdPPYMCZxJaFAn1GUM=@lists.osuosl.org
X-Gm-Message-State: AB4q+uEaJFCqZkx30XQ8UdVOIHD5py3p/IyiYBNG7K6elb1bngvT5MBt
 v3YlGq6xs5anQJ2xQDN0C40TgKWAYR0jaHZIpDVFhKyW0108kqzAdYJq
X-Gm-Gg: AZFdTZcBH2mCEa6pcD35EKTMcV5jIC8s1/KbPX9VRCmeOTxNufRpzLtfAgVrP1JgtzM
 ntkkyneqOtc7qBb01xWkPH40FVHtmvtgXAjV3TqQ/PiVbIdDZpIYtJ6bRW8kgIaAJJMPnAVV4bC
 VZ9zkGeg2UrvSj2vqTiWwwZ/UeUEn6ThnvhmcBXH6glQSThmQH5fbwuVraYRF85fmimGSRZM6dZ
 AvyXB+8J+0wLx3dJGvVGtQIF7npUAREHrfxkSqLaJn+yYx7JFTGHQsld8Ruc7V76S0PfOVjJHr9
 8PHmJArGGCraeCV3xGdE4vU7KD2c2ZjwjEMvgypamB2nCv0t+02vDthLxkgm5mANo880nJ6g6U+
 OFI16kQCnNTmGHZ38xgg/UpOA5rT22X3AQTmPnFzvDu8cIvrjeWdIavbMkLCvDhRdF7lTpukIsr
 oKIeOX0A6yODvHH0UXSZLQ2cye5OYi9eKjaTB+2fpVXr8rLzUxTMUGoDQ/WaZzu6DVybeah713g
 6a+aprHYzdT3khQgatfN9wanGMX+n34kVvUQ5T2zmG8vPCyV8HypZ4A+BOrf2sU+QSVl0Z4L7N1
 THPDSw3xjFmOdFgewwsNrxJjSbhGo0TIa/AKqZAgCx8XkyWtoMtcvl6GQ7Vz+jzezxLjqXSdJgF
 uV7LcT0Mn4iif
X-Received: by 2002:a17:90b:1809:b0:3bb:47bc:e88a with SMTP id
 98e67ed59e1d1-3bbbb6b6092mr6830123a91.52.1798109917564; 
 Thu, 24 Dec 2026 02:58:37 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bba0b0f367sm18322200a91.4.2026.12.24.02.58.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 24 Dec 2026 02:58:36 -0800 (PST)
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
Subject: [PATCH net] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
Date: Thu, 24 Dec 2026 16:28:26 +0530
Message-ID: <20261224105826.501365-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.98.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 24 Dec 2026 13:57:12 +0000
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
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

Cover the whole skb again, and keep only uh->len at one segment. mpnic
relies on the changed checksum, so adjust it too.

Fixes: 5f17ae0f595a ("udp: gso: Fix handling checksum in __udp_gso_segment")
Fixes: 78effd896eee ("udp: Fix UDP length on last GSO_PARTIAL segment")
Reported-by: Phan Son <sonunix@gmail.com>
Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/
Cc: stable@vger.kernel.org
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    b10b446ce7ad, which the report names, still works. It breaks with
    5f17ae0f595a.
    
    Tested with KASAN and igb in QEMU, changed to segment like the 82576
    datasheet describes. UDP GSO with 1200 byte segments, 2490 packets each
    over VXLAN (IPv4 and IPv6), GRE with checksum, and from a bridged netns
    over VXLAN:
    - Before: only the 120 packets that are not segmented by the NIC arrive.
      Same when the NIC ignores the inner checksum from the driver, because
      then the outer one is wrong.
    - After: all arrive in both cases. TCP over VXLAN and plain UDP work
      before and after.
    
    I also ran the TSO functions of ixgbe, i40e, ice, fbnic and mpnic on such
    skbs, and the inner checksum they prepare is now correct in all five.
    udpgso.sh passes.
    
    Not tested on real hardware. Son, could you try it on your ixgbe host?
    
    VXLAN packets that are segmented a second time in software, after
    GSO_PARTIAL, have a wrong outer checksum with and without this patch.
    
    The mpnic part is only needed since its UDP segmentation offload was
    added (6617d7ba6ea8), so stable kernels don't need it.
    
    An LLM was used to help with this patch.

 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c |  7 +++----
 net/ipv4/udp_offload.c                       | 20 +++++++++++++++++---
 2 files changed, 20 insertions(+), 7 deletions(-)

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
index 8c77f6f95fb1..5823a8f768f8 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -488,8 +488,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 	unsigned int mss;
 	bool copy_dtor;
 	__sum16 check;
+	__be16 oldlen;
 	int ret = 0;
 	u16 newlen;
+	u16 len;
 
 	mss = skb_shinfo(gso_skb)->gso_size;
 	if (gso_skb->len <= sizeof(*uh) + mss)
@@ -545,6 +547,14 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 						  ip_hdr(gso_skb)->daddr, 0);
 	}
 
+	/* With GSO_PARTIAL, uh->len is the length of one segment, but the
+	 * checksum covers the whole skb.
+	 */
+	if (skb_shinfo(gso_skb)->gso_type & SKB_GSO_PARTIAL)
+		oldlen = htons(gso_skb->len);
+	else
+		oldlen = udp_hdr(gso_skb)->len;
+
 	skb_pull(gso_skb, sizeof(*uh));
 
 	/* clear destructor to avoid skb_segment assigning it to tail */
@@ -573,7 +583,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 
 	/* compute checksum adjustment based on old length versus new */
 	newlen = sizeof(*uh) + mss;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+	if (skb_is_gso(segs))
+		mss *= skb_shinfo(segs)->gso_segs;
+	check = csum16_add(csum16_sub(uh->check, oldlen),
+			   htons(sizeof(*uh) + mss));
 
 	for (;;) {
 		if (copy_dtor) {
@@ -601,9 +614,10 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 	/* Unless skb fits perfectly as GSO_PARTIAL, the trailing
 	 * segment may not be full MSS, account for that in the checksum
 	 */
+	len = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
 	if (!skb_is_gso(seg))
-		newlen = skb_tail_pointer(seg) - skb_transport_header(seg) + seg->data_len;
-	check = csum16_add(csum16_sub(uh->check, uh->len), htons(newlen));
+		newlen = len;
+	check = csum16_add(csum16_sub(uh->check, oldlen), htons(len));
 
 	udp_set_len_short(uh, newlen);
 	uh->check = check;

base-commit: 19ccdec18fd37b0d8444f1eccf231f2e344450a2
-- 
2.98.0

