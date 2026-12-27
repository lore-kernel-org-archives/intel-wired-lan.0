Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BE85606A31F
	for <intel-wired-lan@archiver.kernel.org>; Sun, 27 Dec 2026 13:31:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=rbY9LxWd;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=zNhr1dIi
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 3D2114051A;
	Sun, 27 Dec 2026 13:31:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tLOkdZ4oNx3c; Sun, 27 Dec 2026 13:31:52 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp4.osuosl.org 31A6E404EB
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798378312;
	b=Wfxlya1ML/fCvXlfFS6VrqkopGfVlIJ+0K8xcnXKuFYsT2jvFOthc7nk6WSacN+2EkcY
	 dT9boFY5Io7ujlqoGCjz2UrsoRnVqAXEzWiyRl6FHwvoQsbPeBlDN07ONM97vjfdWqGkj
	 COkzK94wzoKJpnd3ykwvWeJW5gBenEpzG7ES7jqyrw41u9i24ctnJXBn0g62V1mvprjjD
	 VZD5oIkvu4s0S9x3gSxRGSKULZDoM7OgB+LKLIwpBVxFvUW9gI91vSb8hOzQe0CpH/9qc
	 VDPtHuNT407NH0b/aW8IgjJLRIPOoGdY5OvLHYpCdiXGYuVKjHW38OnpMlkNntkm/lA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798378312;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=JM+wypaVtYmDClguWDlrxxoArQHuUcSZA+CHaU1UiUA=;
	b=LI4VwiqHQC4pvpkstzN4O+ajSf3apGd7RIgcYNr+dvWU8i+KwhpR7ufYhLRuiP6/rajx
	 DePuoBxs4x34N13TKpXRlzUIDlzPUogM7KtRO4cbTuZPrh/aMV65Dtw8Rcg0yZLoQZRdO
	 SK6Axy/bubDyyxRn8uuomACBDpLAwYOPlPLSXtM2VhviIhJ5GVupt283IJKsz1xycXOgS
	 lvGflbpOIc72Sh/Om7nV9kYpcaDDNh46INWTNotZ/huxSrf+fVTB0pBR51C3FbEt0sOxX
	 FUyXp2O9Kyt4mVcdYEJDPCYA208MGPf4DCXJs2Haka47CXHSSvVdmQHiWJTzg1Ikmpw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798378312;
	bh=JM+wypaVtYmDClguWDlrxxoArQHuUcSZA+CHaU1UiUA=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=rbY9LxWdjKJNY8Pevf/9A6Oh42aOgPmnmzfJHWm9V1SbAY2HMxO4p1m7nSjzq0PiD
	 bCSBMQ1vr9s3MYiEazFjp3+NMjoE9YESmT+Ds7rULJxOodNQ/oQuIVEHihQrAlewZD
	 Fa2XI/J+FoUzYS7JHjaIArBZQ/zZSL6pZ67I/bTlNp22jCjkQGgUB9ID7yQD+qem3Y
	 HQeB9iMoY/Yw3o0IzBJV4hj+FrjnY+20C92FejFedJeQUyDjxFH3hAM6WH5F21rQkq
	 +lHuMJqKH6yLXGkTX5RMCRIJvmUAu093jG2pG9xW4udkgKwUOv7fiFoX3KFz8KLmXK
	 +pc+VKCEuHrnw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 31A6E404EB;
	Sun, 27 Dec 2026 13:31:52 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id DB8F62F5
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 03:52:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id CD4C34007B
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 03:52:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id f2uC1jhkrCv4 for <intel-wired-lan@lists.osuosl.org>;
 Sun, 27 Dec 2026 03:52:32 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org D529940055
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::1030"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::1030; helo=mail-pj1-x1030.google.com;
 envelope-from=danishkhateeb03@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=zNhr1dIi
Received: from mail-pj1-x1030.google.com (mail-pj1-x1030.google.com
 [IPv6:2607:f8b0:4864:20::1030])
 by smtp2.osuosl.org (Postfix) with ESMTPS id D529940055
 for <intel-wired-lan@lists.osuosl.org>; Sun, 27 Dec 2026 03:52:31 +0000 (UTC)
Received: by mail-pj1-x1030.google.com with SMTP id
 98e67ed59e1d1-3bbdb234b1fso1587934a91.3
 for <intel-wired-lan@lists.osuosl.org>; Sat, 26 Dec 2026 19:52:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798343551; x=1798948351; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=JM+wypaVtYmDClguWDlrxxoArQHuUcSZA+CHaU1UiUA=;
 b=zNhr1dIixbBCai/UTup5UU1tmReZV7si63ijtS5WSYH+xV0EJw65OI3q8msKeHCfo8
 1Co2NgerpGDjmNsOWZVH1qqS264s19FRZ+EVWPNVY/t7is0FX05r9kkDUZwuApZoQy/n
 YHiB/2EO7+wHu4y+1YhU0MbUxacZ+p1U7YxbHlT+SBem7qBcqWSPLJMZln4ek6nQzJjX
 GzEpQwC6nM0uIVPpIdrsEyrbW9D3cYLXAlvh+rVoReX2KLXD888eCReILIEvT2pHWwkf
 +2fSK5KW9O66Vm9/eubwFxmgMGN4z7KPw/ZViKX8vFhZPztdKsyokSZ8pGACh0Ga4VJU
 tLyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798343551; x=1798948351;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=JM+wypaVtYmDClguWDlrxxoArQHuUcSZA+CHaU1UiUA=;
 b=gnOGkhm+Up/MNoJ0rKsb8lKlaQeTD7tYEDxn8fJfHE0k3P9GgcV6iHUjUvSr5DfL3U
 kEoQ0M6CDfJHnV7SLwZszO40b9r7Wxj+41TSyh2nq4N++JCcTAA+gvG40hnq9/RVxi1t
 R5JCG/8FrdkXBb8ZQcJvPWpxBEjCh+y5eS1lr7hPk2bEgLi8zcKCOdPv36NRR6lm/JNj
 lROnhJFyjOPZY5u1IYN+XZvwQtZi2Dm4a5zp6YZp0FIXv95hzMAJEnMLxT0XbhOh+itQ
 qVlFdDEUbzKjiv8/LWg5zL7JASSHdgT4oNoaPOHYXXCP1KBpJH3wzqRnJzryy2F2pEzo
 /nMA==
X-Forwarded-Encrypted: i=1;
 AL+hErHLqr9us2eQAvFgyRy2kzaNL7j9l5pLpwoLzx74mXTgXSJdaMCsiUpQNWrQJRIJKfrPK9b2x4fTb1qPDU1lexM=@lists.osuosl.org
X-Gm-Message-State: AB4q+uG8aHnE1pt8W+i+6BSajdJqg8QlYRGLigJKNnL3vHDkAwNhuVMj
 faR8Vaa/m0Vo08Eh62aN7Z1GdyrNnI5NlLrbJnHs4sw9JLHp4RTvIMnD
X-Gm-Gg: AZFdTZcRsro8HaIhNcR0IopdJK6G+pt5j/7oe8o68WHPGdAjxhweK57fbGouNPnzvjn
 FHWF+vALRw5Yeb/zfmxdan0u8YygnEgnzvpiUHQ89eGuyz1jWpJLYouj7v/HVp3v3VoQaLMtFR5
 1ykUTgCdysvsedfpmy/X9+Px8Jy2XeyrurMAPSNXyerPon3GTO5coibc+4vx0o1V5Q8puDj3cHL
 seItvVSnTUOMf4DznwOg2g6XG78Q17nQL7QS8BmN7PAFm7zJsFc2F3RCfclsP3w6XwyNfL9HYEy
 y1Ny4P0rJOvlQ/l3gstPis7HBne1k7Le982mqvetCMZSRDQd0GpxHxerK4ZGRAXzJIe2LweQloq
 di8pvgXZt65/KT/I+DSQjeLu8tCxZ4Zf+Kk0cUmQfNUvY9pu3dv1CG0XHTPBpFdZZi7BukDcLJD
 PUUW5njZI4l+ufJ73jaN+EphKy5DHT5Y3y9WQthEK7rOPvs/tKy+U5LTikexKK2E8fzKZC9sk/D
 q+6g+gVpBAWNMFDl6rlHc7SPPSgH2gt9pJgazOIaDXSytlxid96CcKono5G+d/PthB9whcKYzgA
 LmKjui5EIeLv3FkT/5jV2afV0usIvuvBVPCIcaAyLPhBh/N9YRmiAQQxCcUvQcoTWi/hU3jdXR5
 PwrRU/tK5bCy/fUFj/Mie16dmYVLVg09bsg==
X-Received: by 2002:a17:90b:39cf:b0:3bb:9f9e:5f43 with SMTP id
 98e67ed59e1d1-3bbbb8dabd3mr13880351a91.48.1798343550792; 
 Sat, 26 Dec 2026 19:52:30 -0800 (PST)
Received: from archlinux ([2402:e280:3d52:6ed:433e:591b:123:597e])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-3bc7d6f20afsm850675a91.6.2026.12.26.19.52.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 26 Dec 2026 19:52:30 -0800 (PST)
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
Subject: [PATCH net v3] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
Date: Sun, 27 Dec 2026 09:22:19 +0530
Message-ID: <20261227035219.91079-1-danishkhateeb03@gmail.com>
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
tunnels.

Only GSO_PARTIAL needs uh->len to be one segment, so go back to the full
length for other GSO skbs. mpnic relies on the changed checksum, so
adjust it too.

Fixes: 5f17ae0f595a ("udp: gso: Fix handling checksum in __udp_gso_segment")
Fixes: 78effd896eee ("udp: Fix UDP length on last GSO_PARTIAL segment")
Reported-by: Phan Son <sonunix@gmail.com>
Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/
Cc: stable@vger.kernel.org # 7.3.x and older: 335a0378a755: net: gso: clear the GSO state of the last output segment
Tested-by: Phan Son <sonunix@gmail.com> # ixgbe X520, port to 7.0.14
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    v3:
    - List 335a0378a755 in the stable tag. With this patch but without that
      commit, the short last packet gets the length of a full segment. 7.3.y
      and older don't have it. Found by Phan Son.
    - Don't claim to fix packets over 64K in the commit message, see below.
    - Add Son's Tested-by. No code changes.
    
    v2: https://lore.kernel.org/netdev/20261226032603.36997-1-danishkhateeb03@gmail.com/
    - Always use skb->len for the old length, as suggested by Gal. This fixes
      nested tunnels.
    - Only set uh->len to one segment with GSO_PARTIAL. v1 broke the checksums
      of packets that are split because of their frag_list and then segmented
      again in software. Found by Sashiko.
    - Use 32 bit lengths for the checksum, for packets over 64K. Found by
      Sashiko.
    
    v1: https://lore.kernel.org/netdev/20261224105826.501365-1-danishkhateeb03@gmail.com/
    
    Son's mail about v2 isn't on lore. On an X520 with 7.0.14, 750 of 825
    packets over VXLAN are bad without this patch, 75 with it, and none with
    335a0378a755 as well. VXLAN in VXLAN over veth still drops as many as
    without the patch there.
    
    I tested the same on 7.3.11 with an emulated igb. Of 2490 UDP GSO packets
    over VXLAN, GRE, or VXLAN in VXLAN over veth, 120 arrive without this
    patch, 2370 with it, and all with 335a0378a755 as well.
    
    On net, with KASAN, all of them arrive. TCP over VXLAN and plain UDP still
    work, and udpgso.sh passes. The inner checksum that the TSO functions of
    ixgbe, i40e, ice, fbnic and mpnic prepare is correct in all five. I tested
    the frag_list and over 64K cases with skbs built in a test module.
    
    Sashiko: uh->len is still cut to 16 bits when a packet is split because of
    its frag_list and each part is over 64K. I left that. I only get such
    packets from a test module, since sendmsg() and GRO stop at 64K for UDP,
    and inet_gso_segment() cuts iph->tot_len the same way.
    
    VXLAN packets that a device passes on after GSO_PARTIAL, and that are then
    segmented again in software, still have a wrong outer checksum, with and
    without this patch. I only saw that with a test driver.
    
    The mpnic part is only needed since its UDP segmentation offload was
    added (6617d7ba6ea8), so stable kernels don't need it. I can send the
    backports.
    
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

base-commit: 38541e1876059ae879107224d2e9e86d11bb7504
-- 
2.98.0

