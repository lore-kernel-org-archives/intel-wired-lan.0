Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2CF03606A31D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 12:10:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=wnzcezzv;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ISZtRv0C
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 1003180D98;
	Tue,  8 Dec 2026 12:10:55 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id q_7qkWuBoqOI; Tue,  8 Dec 2026 12:10:54 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 57E3480DA5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796731854;
	b=E+ig0AGF8GC2MxP96eOsw5gK4tPUhCNtxIB6h7h/yc6Z7qyrGofvDVCtxBLUuFTxRB0s
	 agqBVT6Q4H5F/GSH5+nDPIB+9QSrPRNmsUikbSgCuvq1IjKw+kNBGpev//vD6uPVuAHDT
	 ZzugHadFnkOauL7KfscxygghWaPptcG5TZxMCfe5Ug8KFFFxoZVRJl4fttd+14tmsvF2Q
	 C+C9FT2/hhfQMOhB7+JrzgZ0A/G97N5XKJS/10NGboE9cS9hHNPQzv64yRfx3V7oriXoS
	 n6DPaZnOAI5isB+WLobXHQ78+hWUYe5NI2YpwhZDgZWWHutmCzQiXqSCbWkqjuBMosA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731854;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=ub0egPV8gV2TyV0nj/pSBzAwd1gkDZvl6b2OJIPv+y8=;
	b=e+NYAs7k+/NCPugWdnYPKxmQhCVXuRnDbpjOjPpn5NsbblvEtujjZ1novckJe/nYfd50
	 jJmm8reGfV7k/NsZB8/h0+Ll1XF7W1lR9iNV5K1IcspijdYDYOkcWjLrdIhb6MWtZAp+B
	 IoCizMCHvSWIF8e9fJFzn2VZP3pDSrLeRJLyEgff9jrtu5uzv9byouKLUUQhAW9utLeVy
	 RN/1Xl02sD5yle2KXWMHo0GRxrwIFEEZmm6CNWsb8GYDYItY+8OYVso1+uF6cLSZC1rkM
	 vQRlvhuhyutVpGlmiL/HtJre9dLxA5MZ9TDrh8q6PDy5gPgjROakBZQb6cdFQmj/mkg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796731854;
	bh=ub0egPV8gV2TyV0nj/pSBzAwd1gkDZvl6b2OJIPv+y8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=wnzcezzvBfN6tBb9HnoKgWEPI+93idkYh0q9pyxHPV7ldHt2oL7JiVUgW/mgzP2Jz
	 L/R21MRnljQ5hbqGGp79hn5R8X5Yvq97wkodJ112+vqF4MNBuyfCf/qAww47xqQEiC
	 jvhrBKac8fvn5UqJxl9nvgsbl74YJvQgGzwl48cwSdCgNzdzrRnlaNmiTuJRAW4wOC
	 yvncD42Y6PRDt5KvcjGSrnLEoczs2CgtkwAkm7n7JV2V/P5KBGVfcPnaV+MDo+5Epp
	 8MUNmmrz6vkSedytfKRsjeEa6AGu+POSOjn5JTB5RXd27q9E+mWEzzQpnSGQkcx9ri
	 CMauVuLN79FDA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 57E3480DA5;
	Tue,  8 Dec 2026 12:10:54 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B4DE225C
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:53 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A6E97400E5
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:53 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id kaZvCw59qkd9 for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 12:10:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org C85BB400AD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=magnus.karlsson@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=ISZtRv0C
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id C85BB400AD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731853; x=1828267853;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=ub0egPV8gV2TyV0nj/pSBzAwd1gkDZvl6b2OJIPv+y8=;
 b=ISZtRv0CpLPGJ7EKXsY+/4GYCJGgldxo7U81D0AWRrYRob1G4XLjGBtB
 CTP/3wD/izlM51nOpNEF0tWpV8pIp6rfO6yBmmHXs/r0GuaLwh+W+Bdkg
 tAjzZwkJKX69hL22cbLbChYPSxVAjDyDGkMeqTJDllIY/4y1ZZmxnwOW5
 3dN6w1Bc5OfkA4pArJ5phHSLKzTSAxkztyisMY4/IG7jyVL9kSH21Tw56
 LXaa0xMhM7glsRFTidVQcImS98IQbA31o//srW555kSjwo0yjx4Rn4O8h
 ewalSH5kW5IhF9xYgIDZhwLtMadCO1+0BDtS0MDiBqXmpYdTrgrZvEEnd A==;
X-CSE-ConnectionGUID: P4jfKtNjQQayDEUiouyksw==
X-CSE-MsgGUID: PbUcD//aR1mtcsNhAX8T5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5693010"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5693010"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:10:53 -0800
X-CSE-ConnectionGUID: pHLx7oJ4RDWjusn0x3THng==
X-CSE-MsgGUID: NZzIwEzsQCuVWtkxfabh0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14837542"
Received: from boxer.igk.intel.com ([10.102.20.173])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 04:10:49 -0800
From: Magnus Karlsson <magnus.karlsson@intel.com>
To: netdev@vger.kernel.org, magnus.karlsson@intel.com,
 magnus.karlsson@gmail.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, bjorn@kernel.org,
 kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Subject: [PATCH net-next v2 08/11] selftests: xsk: check the headers of
 received packets
Date: Tue,  8 Dec 2026 13:09:56 +0100
Message-Id: <20261208120959.1194255-9-magnus.karlsson@intel.com>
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

The RX endpoint checks the length of a received packet and its payload
words, but not its headers, as they are the headers that the TX
endpoint generated. A packet that the device segments has headers that
the device has built, with the IP and UDP lengths and checksums of each
segment, which a test of the segmentation offload must check.

Add check_hdrs to struct pkt_stream, for which the RX endpoint checks
the IP and UDP lengths of each received packet, the IPv4 header
checksum, and the UDP checksum over the whole packet, which must be
set. These packets must have a single frag, which holds all the bytes
to check. csum_add() now also takes buffers of an odd length, as a UDP
packet can be one.

No packet stream sets check_hdrs yet.

Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
---
 .../testing/selftests/net/lib/xsk/test_xsk.c  | 69 ++++++++++++++++++-
 .../testing/selftests/net/lib/xsk/test_xsk.h  |  4 ++
 2 files changed, 71 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
index 75eb4ee929ce..62b99af7b6a7 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c
@@ -141,13 +141,15 @@ void xsk_set_timeout(u32 timeout)
 	thread_tmout = timeout;
 }
 
-/* Add up buf as big-endian 16-bit words, len being even. */
+/* Add up buf as big-endian 16-bit words, padding an odd byte with zero. */
 static u32 csum_add(u32 sum, const void *buf, size_t len)
 {
 	const u8 *pos = buf;
 
 	for (; len > 1; len -= 2, pos += 2)
 		sum += pos[0] << 8 | pos[1];
+	if (len)
+		sum += pos[0] << 8;
 	return sum;
 }
 
@@ -1056,6 +1058,67 @@ static bool is_frag_valid(struct xsk_umem_info *umem, u64 addr, u32 len,
 	return false;
 }
 
+/* Check the IP and UDP lengths and checksums of a received packet of len
+ * bytes at data. The UDP checksum must be set, also over IPv4, where the
+ * sent packets have none, so that only a device that fills it in passes.
+ */
+static bool is_hdr_valid(const void *data, u32 len, u32 nb_frags)
+{
+	const struct udphdr *udp;
+	u32 ip_len, udp_len, sum;
+
+	if (nb_frags != 1) {
+		ksft_print_msg("[%s] header checks need packets of one frag, got %u\n",
+			       __func__, nb_frags);
+		return false;
+	}
+
+	if (flow_family == AF_INET6) {
+		const struct ipv6hdr *ip6 = data + sizeof(struct ethhdr);
+
+		ip_len = sizeof(*ip6);
+		if (ntohs(ip6->payload_len) != len - sizeof(struct ethhdr) - ip_len) {
+			ksft_print_msg("[%s] IPv6 payload length %u, expected %zu\n",
+				       __func__, ntohs(ip6->payload_len),
+				       len - sizeof(struct ethhdr) - ip_len);
+			return false;
+		}
+		sum = csum_add(0, &ip6->saddr, 2 * sizeof(ip6->saddr));
+	} else {
+		const struct iphdr *ip = data + sizeof(struct ethhdr);
+
+		ip_len = sizeof(*ip);
+		if (ntohs(ip->tot_len) != len - sizeof(struct ethhdr)) {
+			ksft_print_msg("[%s] IPv4 total length %u, expected %zu\n",
+				       __func__, ntohs(ip->tot_len),
+				       len - sizeof(struct ethhdr));
+			return false;
+		}
+		if (csum_fold(csum_add(0, ip, sizeof(*ip)))) {
+			ksft_print_msg("[%s] bad IPv4 header checksum 0x%04x\n",
+				       __func__, ntohs(ip->check));
+			return false;
+		}
+		sum = csum_add(0, &ip->saddr, 2 * sizeof(ip->saddr));
+	}
+
+	udp = data + sizeof(struct ethhdr) + ip_len;
+	udp_len = len - sizeof(struct ethhdr) - ip_len;
+	if (ntohs(udp->len) != udp_len) {
+		ksft_print_msg("[%s] UDP length %u, expected %u\n", __func__,
+			       ntohs(udp->len), udp_len);
+		return false;
+	}
+	sum += udp_len + IPPROTO_UDP;
+	if (!udp->check || csum_fold(csum_add(sum, udp, udp_len))) {
+		ksft_print_msg("[%s] bad UDP checksum 0x%04x\n", __func__,
+			       ntohs(udp->check));
+		return false;
+	}
+
+	return true;
+}
+
 static bool is_pkt_valid(struct pkt *pkt, void *buffer, u64 addr, u32 frag_len, u32 len)
 {
 	if (pkt->len != len) {
@@ -1257,7 +1320,9 @@ static int __receive_pkts(struct test_spec *test, struct xsk_socket_info *xsk)
 
 		/* The complete packet has been received */
 		if (!is_pkt_valid(pkt, umem->buffer, first_addr, first_len, pkt_len) ||
-		    !is_offset_correct(umem, pkt, addr))
+		    !is_offset_correct(umem, pkt, addr) || (pkt_stream->check_hdrs &&
+		    !is_hdr_valid(xsk_umem__get_data(umem->buffer, first_addr), pkt_len,
+				  nb_frags)))
 			return TEST_FAILURE;
 
 		pkt_stream->nb_rx_pkts++;
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.h b/tools/testing/selftests/net/lib/xsk/test_xsk.h
index 67bf15c43925..dabd2abab31b 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.h
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.h
@@ -232,6 +232,10 @@ struct pkt_stream {
 	 * room for struct xsk_tx_metadata in front of every descriptor.
 	 */
 	tx_meta_func_t tx_meta;
+	/* Check the IP and UDP headers of each received packet, which must
+	 * have one frag and a UDP checksum.
+	 */
+	bool check_hdrs;
 	bool verbatim;
 };
 
-- 
2.38.1

