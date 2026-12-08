Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E410606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 12:10:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=0B8rglks;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ECeRFma0
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 5197B405B2;
	Tue,  8 Dec 2026 12:10:48 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K9tqmqK97wHw; Tue,  8 Dec 2026 12:10:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org AAB8D405DA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796731847;
	b=B+ymiSklV8VnzqpTy8lipEWRdsbMTWr9vaCOeHKkLsDkys2bUa7JH0on7LKHiwRTmlrJ
	 nlkUnYVZhdSqOziAsRu9MqEYJR/0JWzXsgtRfvbTMMlblskOnqrnurR2LHNCJLZGiumy/
	 33V1WWO4FKYwJQbXmDhxxiIxYGIYV6DUqhK/zqs37q/VPxUI1jEz2BoJ7TmvWIhDMoYb2
	 3uBuW8VwVzVuvc3c6QDB30DXzXBVVLtKQ0g2c0313KJZi4BIw6fcgunLsrDdNdf/KAKED
	 cP0KZrs/HTxLXWI559hHEYXoL1ifX1LUU418YhZYGj4NAVmUHZluXO+JbprnvHoH5qw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731847;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=J901AjPjUvVbHKH6smANxOt098O+z9XHkEDWEBHUtWw=;
	b=NV6e71N3cVhWOsahRGMzQg+D7I6gr9Oy7RCL/wlrp/AijMQHQGscXedleYxfy9Xm0Bb9
	 6muHejohug+eyfyCiuGqQkd4ks4uiWczghdw5vvFt83ZLjo6IAO+9z5BCt534NNR1F4ps
	 eHPSy9jnBvaL19K3JKVQMBWzXFnjnL0QXiP863w7MWEVb0hNLYPF3sz+bbjQhj3nRNK8H
	 3n+1KThmPTNrYI2BGYg0FUEpREhjmoR5aXBGL6pwxlVldl3jDuAF2uhETKBAKei4DlVoh
	 dgBRai33Qo19Atb0YP0yag1OWrHOHh/Up4yd53dhnjyKXuoi9L8frPc3COxW2lEJ5Hg==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796731847;
	bh=J901AjPjUvVbHKH6smANxOt098O+z9XHkEDWEBHUtWw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=0B8rglksUyosXRJ5S2CbASMGVhu7c2aVCBqAGshpf5obktcmh1n7TLKFpD049zsf8
	 0+PLB2fTeyNH0GdQ4L9vCO1iaN8PXz22qoFBXP9SX7ssveMCNgIXOuPmz+PbKVGQ4D
	 4TdUEa7mtyasGQSTHdmzOTZpHA9CiZCG93KK3ZiG5qLFqPvZ9dNBUDnpFzgmHBMoCR
	 mTyX9uW3FNIOM901R+d2aW6fw6WRRw4417hpZu3MK1IapBiWcuiAI3vJOe4TmSPE62
	 /n15LK0euI2z4NioOiz3SRV67/5xScif1DpElk2vCuvhjNL1JiRcLWmYDAhqCsK5jC
	 5uV74sQSpSq9Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id AAB8D405DA;
	Tue,  8 Dec 2026 12:10:47 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 4E57F36A
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:46 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 40338403D9
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id K6ioAew-778C for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 12:10:45 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 786AD400AD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=magnus.karlsson@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=ECeRFma0
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 786AD400AD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731846; x=1828267846;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=J901AjPjUvVbHKH6smANxOt098O+z9XHkEDWEBHUtWw=;
 b=ECeRFma0cb21SskHVv4YnSu2guoJbzx86JMn1ZlhbSuFP8toI1JtI088
 xUrE3euPlyRx56JSk731B/olGJ880HVdbUy64r8yEbsZm2Q12ghda/L0d
 j/ECBUj/GR+8nhvUoCjt9jkg8ncAe59aX5A2kOhG9+7/xUgBFswopBAno
 ZzH38MCVMyv6iJMZAMsZdNX94FiaJORr0+f9Lfv/SLbJL4EMNjqMXU4J2
 h+3BKV0maLAa9NOXlXYSF8//8oJ+lHxfUbvEGY+OaI7jOQi2Y2cYpnMkj
 JkLMkYnNgP5NVo86yBQSy3DL2Jn6DRiUwYvbWrmA2acBsYkTQCMCHkkCR g==;
X-CSE-ConnectionGUID: Ej0aqXFkSXaZZjuw6cycGw==
X-CSE-MsgGUID: tnPaDDPmSD6DyySPMquu8w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5692989"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5692989"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:10:46 -0800
X-CSE-ConnectionGUID: 3Sa3LiMyT1y7Lpsg2vxDRw==
X-CSE-MsgGUID: Ug2iTFhVRM+mqWnoDLa27Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14837506"
Received: from boxer.igk.intel.com ([10.102.20.173])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 04:10:41 -0800
From: Magnus Karlsson <magnus.karlsson@intel.com>
To: netdev@vger.kernel.org, magnus.karlsson@intel.com,
 magnus.karlsson@gmail.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, bjorn@kernel.org,
 kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Subject: [PATCH net-next v2 06/11] selftests: xsk: pace the TX endpoint by
 received packets
Date: Tue,  8 Dec 2026 13:09:54 +0100
Message-Id: <20261208120959.1194255-7-magnus.karlsson@intel.com>
X-Mailer: git-send-email 2.38.1
In-Reply-To: <20261208120959.1194255-1-magnus.karlsson@intel.com>
References: <20261208120959.1194255-1-magnus.karlsson@intel.com>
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
X-Spam-Status: No, score=-19.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The TX endpoint stops sending while too many packets are in flight. It
counts each valid packet that it sends as one in flight, and the RX
endpoint reports the packets that it has received, or skipped as
invalid. A USO request is one packet to the TX endpoint but arrives as
one packet per segment, so the count would go negative and no longer
limit what the RX endpoint must take in.

Add extra_rx_pkts to struct pkt, the number of packets beyond the first
that a sent packet arrives as, and count one more than that in flight.
All packet streams so far leave it at 0. The room left for a batch
assumes a packet per descriptor, so also stop a batch before its packets
would arrive as more packets than the UMEM has frames, and hold back the
next packet until there is room for all the packets that it arrives as.

Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
---
 .../testing/selftests/net/lib/xsk/test_xsk.c  | 39 ++++++++++++++++---
 .../testing/selftests/net/lib/xsk/test_xsk.h  |  5 +++
 2 files changed, 38 insertions(+), 6 deletions(-)

diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
index f13e1c88d346..b1b6a248e333 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c
@@ -1344,23 +1344,41 @@ static int receive_pkts(struct test_spec *test)
 	return TEST_PASS;
 }
 
+/* The number of packets that a sent packet arrives as at the RX endpoint */
+static u32 pkt_rx_pkts(const struct pkt *pkt)
+{
+	if (!pkt || !pkt->valid)
+		return 0;
+	return 1 + pkt->extra_rx_pkts;
+}
+
 static int __send_pkts(struct ifobject *ifobject, struct xsk_socket_info *xsk,
 		       bool test_timeout)
 {
-	u32 i, idx = 0, valid_pkts = 0, valid_frags = 0, buffer_len;
+	u32 i, idx = 0, valid_pkts = 0, valid_frags = 0, buffer_len, max_in_flight;
 	struct xsk_umem_info *umem = ifobject->xsk_arr[0].umem;
 	struct pkt_stream *pkt_stream = xsk->pkt_stream;
 	bool use_poll = ifobject->use_poll;
 	struct pollfd fds = { };
+	struct pkt *next;
 	int ret;
 
 	buffer_len = pkt_get_buffer_len(umem, pkt_stream->max_pkt_len);
+	max_in_flight = umem_size(umem) / buffer_len;
 	if (pacing_tx_sync())
 		return TEST_FAILURE;
 
-	/* pkts_in_flight might be negative if many invalid packets are sent */
-	if (pkts_in_flight >= (int)((umem_size(umem) - xsk->batch_size * buffer_len) /
-	    buffer_len) && !test_timeout) {
+	next = pkt_stream_get_next_tx_pkt(pkt_stream);
+	if (next)
+		pkt_stream_cancel(pkt_stream);
+
+	/* pkts_in_flight might be negative if many invalid packets are sent.
+	 * A packet may arrive as more packets than a batch leaves room for.
+	 */
+	if ((pkts_in_flight >= (int)((umem_size(umem) - xsk->batch_size * buffer_len) /
+	     buffer_len) ||
+	     pkts_in_flight + (int)pkt_rx_pkts(next) > (int)max_in_flight) &&
+	    !test_timeout) {
 		/* Only RX progress reports can lower pkts_in_flight. */
 		if (xsk_peer_skipped(ctrl_peer)) {
 			ksft_print_msg("RX skipped the case with %d packets in flight\n",
@@ -1411,6 +1429,15 @@ static int __send_pkts(struct ifobject *ifobject, struct xsk_socket_info *xsk,
 		if (!pkt)
 			break;
 
+		/* Leave the rest of the batch if it would overflow the RX UMEM. */
+		if (i && !test_timeout &&
+		    pkts_in_flight + (int)(valid_pkts + pkt_rx_pkts(pkt)) >
+		    (int)max_in_flight) {
+			pkt_stream_cancel(pkt_stream);
+			xsk_ring_prod__cancel(&xsk->tx, xsk->batch_size - i);
+			break;
+		}
+
 		nb_frags = pkt_nb_frags(umem->frame_size, pkt_stream, pkt);
 		if (nb_frags > xsk->batch_size - i) {
 			pkt_stream_cancel(pkt_stream);
@@ -1449,8 +1476,8 @@ static int __send_pkts(struct ifobject *ifobject, struct xsk_socket_info *xsk,
 			}
 		}
 
-		if (pkt && pkt->valid)
-			valid_pkts++;
+		/* The RX endpoint reports progress in received packets. */
+		valid_pkts += pkt_rx_pkts(pkt);
 		valid_frags += nb_frags;
 	}
 
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.h b/tools/testing/selftests/net/lib/xsk/test_xsk.h
index f899d9ba3079..025a7c1c9275 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.h
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.h
@@ -205,6 +205,11 @@ struct pkt {
 	 * payload of a received packet starts, 0 but for USO segments.
 	 */
 	u32 payload_off;
+	/* Packets beyond the first that a sent packet arrives as. In a
+	 * stream with an entry per descriptor, set it in every entry of the
+	 * packet.
+	 */
+	u32 extra_rx_pkts;
 };
 
 struct pkt_stream {
-- 
2.38.1

