Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3D2C2606A31F
	for <intel-wired-lan@archiver.kernel.org>; Wed, 30 Dec 2026 15:29:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=NdCIgWmf;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fior3pMq
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1F91680B39;
	Wed, 30 Dec 2026 15:29:33 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 5i2rqZivSVsP; Wed, 30 Dec 2026 15:29:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp1.osuosl.org 54EC580B1C
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1798644571;
	b=IL5fS4FDfCCoktCDLI1WTbzxyajI+NLXWY/KVrwE56HU1XbyPWlyZbaWtkj7syooAFMi
	 hiD/qFoDENzsIr/H3dXMZvg2bIEr1CyPnKcUrMbhPL3yb4mPKBbYgD6VS8JrXnpg2ODop
	 M+oF6wshY1EH9CP9IEMYAx29Jpc1CK9o8w9xA9ycSEqIDhPpzQv34JCeVxGaaspSfREtx
	 7h0McO/j66Uf6taKJjkaeskHsWDu/RbOnyOj1HpqXkv7KQa0BD3rz3qCxBaluzgpxpe7J
	 0YlVEY0zfNz4+urbJWBK+Ffqxcd6vk1LVjS2XrKFFjGRJtijRmOZEXHYiGuW6oPISCw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1798644571;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding:
	 X-Mailman-Approved-At:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=wZpzzXwrf2JPJeWkl2ov74FCMrrIsqmvr/gA9VnPbFo=;
	b=sFEb+dMpPkITWfhIWgwvigRZigXK5uSLqZE7flcglPbfOlAWgsjyAmhf8N9gHdqpu8mV
	 2Wcgbqy5cssE7AJuFLVrhd2SdCBDLlALIANJKK+7xhFEkFw8AJDJlj1EF7yxXHgWa8MVs
	 VzrcbUAxWV9VWL+crTLbmZoXbwhAO3raK797DqQoAs1rgXUYaImhdy5XAppgFz7XvIMmp
	 FSV+ZEniuzRQJx03CoLvtMKS35VDyeHNL93NUwTCRoYh/vv3sMR78T4P32IurVYijg2sE
	 GvrtIZOs6ickxr2iFJhepQLSBDcQr+WFFkLJNO/RHJTbRllTqaaLz+Pz/i2MSpWQyJw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1798644571;
	bh=wZpzzXwrf2JPJeWkl2ov74FCMrrIsqmvr/gA9VnPbFo=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=NdCIgWmfMyL6Mk7o+TGjzbf34htZufFyu9IO0QiFFeV1F0HGb2l2Ij1EfpJH08uke
	 D/rPH2uZF8IyBdt1+N4c7BgCIJ0MNnGhk91PQmJH/Z9YgiiNGM0jUW9wWR5+4cDvvx
	 TCpzjU5ot044gkR8xCfP4j5RBp8Q3Djb8T1R8iiayimKIbeHU+tvYrR7ezJGhMPmH5
	 3KJ5EwicneMcpa/EYWkpSA6QPf0RK5EcTxDuLSt7F42x7PWjnAek/SnEPQI5+12Ih/
	 n6UzPocq0Ne4K1o4nvmXo7QsWFGq0ykT2bgMhmx2ufJeCnrCxLSBR5XilK1beHHj2Q
	 WtNoxAcaGCTTg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 54EC580B1C;
	Wed, 30 Dec 2026 15:29:31 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6D411D32
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 13:20:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 52D77400EF
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 13:20:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id z3Y5xRfUsRgA for <intel-wired-lan@lists.osuosl.org>;
 Wed, 30 Dec 2026 13:20:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.3 smtp2.osuosl.org 2A086400AF
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip="2607:f8b0:4864:20::c2a"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2607:f8b0:4864:20::c2a; helo=mail-oo1-xc2a.google.com;
 envelope-from=danishkhateeb03@gmail.com; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com
 header.a=rsa-sha256 header.s=20260707 header.b=fior3pMq
Received: from mail-oo1-xc2a.google.com (mail-oo1-xc2a.google.com
 [IPv6:2607:f8b0:4864:20::c2a])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 2A086400AF
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 13:19:58 +0000 (UTC)
Received: by mail-oo1-xc2a.google.com with SMTP id
 006d021491bc7-71e0105c82aso3587645eaf.0
 for <intel-wired-lan@lists.osuosl.org>; Wed, 30 Dec 2026 05:19:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1798636798; x=1799241598; darn=lists.osuosl.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
 bh=wZpzzXwrf2JPJeWkl2ov74FCMrrIsqmvr/gA9VnPbFo=;
 b=fior3pMqekYgaSvtqPq77EyYYL/YKWFH6GmFsZrBqhm0IzZs5ET7hO8Cc/tJFDdzl7
 f+xeFiHKZzOZEUXRk0YIqR/CmySlClBrI28/EG82nfwqxrKe7FZ1qeWq7VAHMhsy47L7
 jx220dOd4OU5qrOLAI1ywjARRaP43cdRdXez7UKQlw1kK4bbIjc8TtbsyD7YWNcxWxmm
 HuousE7sUEOj2HmVMSVjq3rSkNH41as/JItCAyc/9g1mAu2m/B6WMJQ93BMF/b8KjALU
 l+E7gYwLhIP7exfIFx3+s8itVmOi+6X2K6NHyNOZS5HxnlPFd0BmtUcxQ0ETlGI/EZIZ
 j7ZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1798636798; x=1799241598;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=wZpzzXwrf2JPJeWkl2ov74FCMrrIsqmvr/gA9VnPbFo=;
 b=iOwdPMYmxgRuicPmRC0PUcZxTGeW/+mc5xeE8JLerZtH3nk3aW9Czttxe7h5m+BJ+q
 FHUW2nKxifCOqhmQFEiOVP5698v2o1xDZo+hBCrDF0+YhBr3CAt+9c+7Nz01VsxPFfb6
 zaJtqLZFz6ysOFqCY8fwtBCKSn07awU8lumP1vc5pMxQLd4T4XTw2W/iXILZ9xDpT97D
 mFXN/svnbLnxHdgVnz0ELxbQiMrVNwN6cBZsEJmJcaAJZHaS+hwci+7+wcBaCw0rZtW4
 OFpb0Wlckuj6x/T5ktHwFADSTJrIR1E7dX0CCa55TgElcPDe3/HoQJvwaUWTaUoHX5BV
 jGjw==
X-Forwarded-Encrypted: i=1;
 AL+hErGmV22YI6zRi0fhRUuaPlH6zFDi+Cp425AmF8MbpnSOBwf4lLxS/hYEdxXAhQrBf4Q+XT2OUsBweJ/RDPoQ6OM=@lists.osuosl.org
X-Gm-Message-State: AB4q+uGu33BbHYLAUtkrWYJGL2p2FOkl5n5GrNU6RF8V+0WybYiO0vk1
 ndpY2Cd9ZueKG21MbqKrIIyQ2a/jtI5UFdJBSW3Rw4YqJw8fwwbiouz8
X-Gm-Gg: AZFdTZfcBw/E2c+LpR7z4d1tCuQxM2BmiD0Ep123FM3JlnqKzExX7EAPB5Uc06wXgkz
 ZR6rir6ETnq/H/BYdcjIlaY8+ODpyotGC6vxGpk/lJ2c5z60RBUVCucfjUK7XBoMQJbVkvoZLhZ
 idsSD0Nb5mJN+brNHnXNCfh35OMG/nd8eq6iHGETUqH4waKNWhHc3a+jR7Up0cC36ybGllx3dAk
 RfvLHXdfjwB9a9sGwiAKpisE06QvTz3kl93LGVE1ts2PBaE5/YKnGthUWGkkSe4uJJXwa5LANMk
 vjnw9ROmv9J/xP2PSg/N/Q+nOEBVAW/UmsDC9atRX9ygS3lNynKeGSrHQ0ExdYd/Ep2me0xbVZt
 6BmvRDXV3ptdHWDbAxmfTY0w6OT6c9yknDo1sNlX9NchuYyLbSTOA4YAgLArfLMQXbhi0oq+toX
 S36CDzGGgwkxQoZFwSGyd01S9tDnKGH5QoggQrCZXc7ehUHUNEy88N+eDBpBTUYF1q4sg66h8cT
 +14haXEw0xA2xcIEbe2U13HgRk577Giw/YP6hD0Gbsempgho6oBcmCXu+bon+VAwDPDWIuC3GzQ
 pR35E3R64ZvjfqDYKqYlgz3Q6MJL6lvTfB/xHKReqiGPL8kAkBTEDPJwtsdMLsDUFe43e39uJ6s
 Q6+o5PBfR893a6KPslPY=
X-Received: by 2002:a05:6820:2906:b0:71b:f012:5ad3 with SMTP id
 006d021491bc7-73ac6678cc0mr21848224eaf.54.1798636797870; 
 Wed, 30 Dec 2026 05:19:57 -0800 (PST)
Received: from archlinux.lan ([136.34.156.120])
 by smtp.gmail.com with ESMTPSA id
 586e51a60fabf-5220f0d9bc2sm18162458fac.8.2026.12.30.05.19.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 30 Dec 2026 05:19:56 -0800 (PST)
From: Danish Khateeb <danishkhateeb03@gmail.com>
To: Willem de Bruijn <willemb@google.com>,
 "David S . Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>
Cc: Simon Horman <horms@kernel.org>, Andrew Lunn <andrew+netdev@lunn.ch>,
 Gal Pressman <gal@nvidia.com>, Dragos Tatulea <dtatulea@nvidia.com>,
 Alice Mikityanska <alice.kernel@fastmail.im>,
 Alexander Duyck <alexanderduyck@fb.com>,
 Daniel Zahka <daniel.zahka@gmail.com>,
 Tony Nguyen <anthony.l.nguyen@intel.com>, Phan Son <sonunix@gmail.com>,
 kernel-team@meta.com, netdev@vger.kernel.org,
 intel-wired-lan@lists.osuosl.org, regressions@lists.linux.dev,
 Danish Khateeb <danishkhateeb03@gmail.com>, stable@vger.kernel.org
Subject: [PATCH net v4] udp: gso: Fix checksums of tunneled GSO_PARTIAL packets
Date: Wed, 30 Dec 2026 07:19:54 -0600
Message-ID: <20261230131954.127319-1-danishkhateeb03@gmail.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Wed, 30 Dec 2026 15:29:26 +0000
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
X-Spam-Status: No, score=-16.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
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

Cover the whole skb again, and use skb->len for the old length, since
uh->len can be the length of one segment if the skb was segmented
before. In that case, __skb_udp_tunnel_segment() can still get the outer
checksum wrong. That is a separate problem, which this doesn't fix.

Only GSO_PARTIAL needs uh->len to be one segment, so go back to the full
length for other GSO skbs. mpnic relies on the changed checksum, so
adjust it too.

Fixes: 5f17ae0f595a ("udp: gso: Fix handling checksum in __udp_gso_segment")
Fixes: 78effd896eee ("udp: Fix UDP length on last GSO_PARTIAL segment")
Reported-by: Phan Son <sonunix@gmail.com>
Closes: https://lore.kernel.org/netdev/CAMTpurBvr-ebHNMB-KF_JD9O2sWL6ydvoqB45uVw8cfZcA4eRA@mail.gmail.com/
Cc: stable@vger.kernel.org # 7.3.x and older: 335a0378a755: net: gso: clear the GSO state of the last output segment
Tested-by: Phan Son <sonunix@gmail.com> # ixgbe X520, port to 7.0.14
Reviewed-by: Gal Pressman <gal@nvidia.com>
Tested-by: Gal Pressman <gal@nvidia.com>
Reviewed-by: Alexander Duyck <alexanderduyck@fb.com> # mpnic and fbnic
Signed-off-by: Danish Khateeb <danishkhateeb03@gmail.com>
---

Notes:
    v4:
    - Don't cut UDP lengths over 64K to 16 bits: make newlen an unsigned int
      and use udp_set_len(). Found by Sashiko.
    - Commit message: don't claim to fix nested tunnels, and mention the
      remaining outer checksum problem.
    - Fix the order of the variables (Gal).
    - Add the tags from Gal and Alexander. The rest of the code is unchanged.
    
    v3: https://lore.kernel.org/netdev/20261227035219.91079-1-danishkhateeb03@gmail.com/
    - List 335a0378a755 in the stable tag. With this patch but without that
      commit, the short last packet gets the length of a full segment. 7.3.y
      and older don't have it. Found by Phan Son.
    
    v2: https://lore.kernel.org/netdev/20261226032603.36997-1-danishkhateeb03@gmail.com/
    - Always use skb->len for the old length, as suggested by Gal.
    - Only set uh->len to one segment with GSO_PARTIAL. v1 broke the checksums
      of packets that are split because of their frag_list and then segmented
      again in software. Found by Sashiko.
    
    v1: https://lore.kernel.org/netdev/20261224105826.501365-1-danishkhateeb03@gmail.com/
    
    About the netdev bot's review of v3:
    
    - Outer checksum: VXLAN packets that a device passes on after GSO_PARTIAL,
      and that are then segmented again in software, still have a wrong one,
      with and without this patch. I only saw that with a test driver. The bot
      names bnxt VF representors, and from the code that looks right, but I
      can't test it. It needs its own fix.
    - Nested tunnels: VXLAN in VXLAN over veth works with this patch on net, and
      on 7.3.11 with 335a0378a755. On 7.0.14, Son still saw 750 of 825 packets
      dropped, as many as without it. I don't know why.
    - Over 64K: inet_gso_segment() and ipv6_gso_segment() cut the IP length the
      same way, so such packets still don't get through. I only get them from a
      test module.
    
    Tested on net with KASAN and an emulated igb. Of 2490 UDP GSO packets over
    VXLAN, GRE, or VXLAN in VXLAN over veth, 120 arrive without this patch, and
    all with it. TCP over VXLAN and plain UDP still work, and udpgso.sh passes.
    The inner checksum that the TSO functions of ixgbe, i40e, ice, fbnic and
    mpnic prepare is correct in all five.
    
    The tunnel tests give the same results on 7.3.11 with 335a0378a755.
    
    The mpnic part is only needed since its UDP segmentation offload was added
    (6617d7ba6ea8), so stable kernels don't need it. I can send the backports.
    
    An LLM was used to help with this patch.

 drivers/net/ethernet/meta/mpnic/mpnic_txrx.c |  7 +++--
 net/ipv4/udp_offload.c                       | 28 ++++++++++++++------
 2 files changed, 23 insertions(+), 12 deletions(-)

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
index 8c77f6f95fb1..590c5643a78e 100644
--- a/net/ipv4/udp_offload.c
+++ b/net/ipv4/udp_offload.c
@@ -483,13 +483,13 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 {
 	struct sock *sk = gso_skb->sk;
 	unsigned int sum_truesize = 0;
+	unsigned int mss, len, newlen;
 	struct sk_buff *segs, *seg;
 	struct udphdr *uh;
-	unsigned int mss;
 	bool copy_dtor;
+	__wsum partial;
 	__sum16 check;
 	int ret = 0;
-	u16 newlen;
 
 	mss = skb_shinfo(gso_skb)->gso_size;
 	if (gso_skb->len <= sizeof(*uh) + mss)
@@ -545,6 +545,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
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
@@ -573,7 +579,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 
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
@@ -585,7 +596,7 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
 		if (!seg->next)
 			break;
 
-		udp_set_len_short(uh, newlen);
+		udp_set_len(uh, newlen);
 		uh->check = check;
 
 		if (seg->ip_summed == CHECKSUM_PARTIAL)
@@ -601,11 +612,12 @@ struct sk_buff *__udp_gso_segment(struct sk_buff *gso_skb,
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
 
-	udp_set_len_short(uh, newlen);
+	udp_set_len(uh, newlen);
 	uh->check = check;
 
 	if (seg->ip_summed == CHECKSUM_PARTIAL)

base-commit: a522a9955927556602df5ed2d8be68cd72531f16
-- 
2.56.1

