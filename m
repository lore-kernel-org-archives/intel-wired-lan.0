Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4C9AD606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 12:10:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=o7rC3qXV;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OHwH8zHv
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 30CFC405D7;
	Tue,  8 Dec 2026 12:10:46 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id S34JSvO886-K; Tue,  8 Dec 2026 12:10:43 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org C183E405B2
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796731843;
	b=JVoHeK77eM7A9fbuWCShoSBBhWUA4Kc6bkUAevUes3OIMhB/ME0ex9zouquvulKDSkKA
	 cwR8arb/UpVRvLUNt+CwJy77VGRHXaVxnfDND3fCuz54wvKqlDaozqLKWD7Rzq221n/aN
	 0vvokHvZmV+nlilpiuig5VoDtl5GLywvgD5Gv+E9fO+ApEf45C44gPieADgnVF7xnBt2s
	 j7mA3e6HPZqNlK5RKGr6QCoATQ4XVX4N3c2EKS9RG81nnWIHKnOZTgwgrh4vRRp7699aB
	 TO4z1MBQhiIhRT39P1B/9thIhoTRZWzCWhkKczO9mp5Xv1cV8O3VCk6Qyn1FaC3tUNw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731843;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=8Ccz8Gcl44skZ3nLlohjQbhQ9L03Y7nkOfx+pIYpcyg=;
	b=lmc3sq0WRoC2Q642BYZWr7+pf9jiBLxVO3bJpRPjKf9xs5UrIqhOgbXIxmUF9WZ2y0IZ
	 78ZF/O1MmT4Iw7x9aepeIpagahXvKKznxpzxLQ8M7zJScX/M4DoK5WRumNBSeDmvf2vE7
	 H5ZKyYTEBTs5INXpAgCICr995FeFQDpWUcFL9uiloTLzU7SiqX4a5v+FQCF0KX1CK4eMN
	 UZ7uvUp4pkVPtbJDeu9yNVOU+o0RerSnRQbjcJunNte4TuRGRRO3pxR/geDq7cx73xOBF
	 ml9/t7D/0TBsugfkPLNxwKQ+lfn2UxPc5bwFqk0IlOErRHhMayMxCI83PSVr+EiLwKw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796731843;
	bh=8Ccz8Gcl44skZ3nLlohjQbhQ9L03Y7nkOfx+pIYpcyg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=o7rC3qXV0rP5xedR/SfZWc9Y695wY/r0awhi6n0kG5N7um7pVQZlMHnFBe+A2zlJH
	 faVSh+WHTm1qtfBtjfw5VqdigFAxCI7S4KHhz8YPYAL74LGfrmAnouhwTInoqta5cF
	 pmu/eQdHU2sU3bZe7vVQrdGs5rK9t0OzFeSqyfurpDCmBUZiggLjJZojMw+fj2aSTd
	 SrtB3HjPL3Ie1TFT6+2roPTm/NT0On7ds89iVUK39SXk5j+1e/0nOBELCZQ937fmRx
	 a94CqUwE0lEgOMQdDZPrKLyF8iLp8g9cxe8C+myowGo8/bZ87TRSN+lPeXQZv9GYIM
	 HvNj9wmHmEWrA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id C183E405B2;
	Tue,  8 Dec 2026 12:10:43 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id B53AE1C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:42 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id A77F1400E5
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:42 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id CrShTjMbFmGE for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 12:10:41 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org B78A2400AD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=magnus.karlsson@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=OHwH8zHv
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id B78A2400AD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731842; x=1828267842;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=8Ccz8Gcl44skZ3nLlohjQbhQ9L03Y7nkOfx+pIYpcyg=;
 b=OHwH8zHvBmEdRk6kRK5cB8u2M4RM6OqvtuAGAPH4pWkrWjalf6WKDfjS
 uXwWiVS9ZtA5//Zz1STI2AIw2iJr0ueUqh8hVOlW2G4WEzbx0WXx9o8MZ
 cTA5B3/xhD4M6h5y+Koaya0NHfLxayBL45pNKg9rX9znnTgyKoLWLFlU9
 eoShZSWsu90K5nLMEKWrSBe/NNYJY6sZaqbZIwMuUwjeoVCJVhD4W+1R3
 dTB/9gmWYiMwkU56A1ARHLZveaze81FEkB2BNpNH7vVQNmiIamcQ/x7qq
 QEq0txsue45MziN3dFsLu+spANSQHqziJ++pUtsplgDNti4q60gczuWmA Q==;
X-CSE-ConnectionGUID: e9tnUEACQT6rpmd3XQ9I1g==
X-CSE-MsgGUID: 2A1r34/SRJOZqvwOj53ttA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5692981"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5692981"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:10:42 -0800
X-CSE-ConnectionGUID: nD4ttD3BRCa+8VxIgqfEng==
X-CSE-MsgGUID: mIY5/ExLS8SUAtlvUkM/OA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14837483"
Received: from boxer.igk.intel.com ([10.102.20.173])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 04:10:38 -0800
From: Magnus Karlsson <magnus.karlsson@intel.com>
To: netdev@vger.kernel.org, magnus.karlsson@intel.com,
 magnus.karlsson@gmail.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, bjorn@kernel.org,
 kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Subject: [PATCH net-next v2 05/11] selftests: xsk: let a received packet start
 inside the sent payload
Date: Tue,  8 Dec 2026 13:09:53 +0100
Message-Id: <20261208120959.1194255-6-magnus.karlsson@intel.com>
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

The RX endpoint checks a received packet against the packet that was
sent, assuming that its UDP payload starts where the payload of the sent
packet does, and that the payload words of a frag are 4-byte aligned in
memory. A sent USO request arrives as several packets, each with the IP
and UDP headers of the request in front of a part of its UDP payload. A
segment after the first starts at a multiple of the segment size into
that payload, and its words are not aligned, as the PKT_HDR_PAD bytes
that align them only precede the first segment.

Add payload_off to struct pkt, the offset into the UDP payload of the
sent packet at which the UDP payload of the received packet starts.
is_frag_valid() keeps its checks of the packet number of the first
payload word of a frag and of the sequence numbers of its first and
last payload words, but now finds these words, and the sequence numbers
that they should have, from that offset rather than from the bytes
processed, and reads them with memcpy(). pkt_dump() takes the
payload words that it prints, as they need not follow the header.

All packet streams have a payload_off of 0, for which the checks are as
before.

Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
---
 .../testing/selftests/net/lib/xsk/test_xsk.c  | 119 +++++++++++-------
 .../testing/selftests/net/lib/xsk/test_xsk.h  |   4 +
 2 files changed, 78 insertions(+), 45 deletions(-)

diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
index 2aadb95c61fa..f13e1c88d346 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c
@@ -876,25 +876,43 @@ static int pkt_stream_generate_custom(struct test_spec *test, struct pkt *pkts,
 	return 0;
 }
 
-static void pkt_print_data(u32 *data, u32 cnt)
+/* Read a payload word, which a received segment need not keep aligned. */
+static u32 payload_word(const void *data)
+{
+	u32 word;
+
+	memcpy(&word, data, sizeof(word));
+	return ntohl(word);
+}
+
+/* UDP payload offset of the first payload word at or after UDP payload
+ * offset off. The payload of a packet starts with PKT_HDR_PAD zero bytes.
+ */
+static u32 first_word_offset(u32 off)
+{
+	if (off <= PKT_HDR_PAD)
+		return PKT_HDR_PAD;
+	return PKT_HDR_PAD + ALIGN(off - PKT_HDR_PAD, sizeof(u32));
+}
+
+static void pkt_print_data(const void *data, u32 cnt)
 {
 	u32 i;
 
 	for (i = 0; i < cnt; i++) {
-		u32 seqnum, pkt_nb;
+		u32 word = payload_word(data + i * sizeof(u32));
 
-		seqnum = ntohl(*data) & 0xffff;
-		pkt_nb = ntohl(*data) >> 16;
-		ksft_print_msg("%u:%u ", pkt_nb, seqnum);
-		data++;
+		ksft_print_msg("%u:%u ", word >> 16, word & 0xffff);
 	}
 }
 
-/* With eth_header, len counts the bytes after the test header. */
-static void pkt_dump(void *pkt, u32 len, bool eth_header)
+/* Dump the MAC addresses of pkt with eth_header, and the payload words in
+ * the len bytes at data.
+ */
+static void pkt_dump(void *pkt, bool eth_header, const void *data, u32 len)
 {
 	struct ethhdr *ethhdr = pkt;
-	u32 i, words, *data;
+	u32 i, words;
 
 	if (eth_header) {
 		/*extract L2 frame */
@@ -905,10 +923,6 @@ static void pkt_dump(void *pkt, u32 len, bool eth_header)
 		ksft_print_msg("\nDEBUG>> L2: src mac: ");
 		for (i = 0; i < ETH_ALEN; i++)
 			ksft_print_msg("%02X", ethhdr->h_source[i]);
-
-		data = pkt + PKT_HDR_SIZE;
-	} else {
-		data = pkt;
 	}
 
 	/*extract L5 frame */
@@ -918,7 +932,7 @@ static void pkt_dump(void *pkt, u32 len, bool eth_header)
 	ksft_print_msg("....");
 	if (words > PKT_DUMP_NB_TO_PRINT) {
 		ksft_print_msg("\n.... ");
-		pkt_print_data(data + words - PKT_DUMP_NB_TO_PRINT,
+		pkt_print_data(data + (words - PKT_DUMP_NB_TO_PRINT) * sizeof(u32),
 			       PKT_DUMP_NB_TO_PRINT);
 	}
 	ksft_print_msg("\n---------------------------------------\n");
@@ -965,12 +979,18 @@ static bool is_adjust_tail_supported(struct xsk_xdp_progs *skel_rx)
 	return skel_rx->bss->adjust_value != -EOPNOTSUPP;
 }
 
-static bool is_frag_valid(struct xsk_umem_info *umem, u64 addr, u32 len, u32 expected_pkt_nb,
-			  u32 bytes_processed)
+/* Check the first and last payload word of a frag of pkt. The UDP payload of
+ * a received packet starts at UDP payload offset pkt->payload_off of the sent
+ * packet, which is not 0 for a segment of a USO request.
+ */
+static bool is_frag_valid(struct xsk_umem_info *umem, u64 addr, u32 len,
+			  const struct pkt *pkt, u32 bytes_processed)
 {
-	u32 seqnum, pkt_nb, *pkt_data, words_to_end, expected_seqnum;
+	u32 udp_hdr_end = PKT_HDR_SIZE - PKT_HDR_PAD, off, first, last, word;
+	u32 plen = len;
 	void *data = xsk_umem__get_data(umem->buffer, addr);
 	u64 umem_sz = umem_size(umem);
+	void *udp_data = data;
 
 	if (addr >= umem_sz || addr + len > umem_sz) {
 		ksft_print_msg("Frag invalid addr: %llx len: %u\n",
@@ -982,59 +1002,68 @@ static bool is_frag_valid(struct xsk_umem_info *umem, u64 addr, u32 len, u32 exp
 			       (unsigned long long)addr, len);
 		return false;
 	}
-	if (len < (bytes_processed ? 0 : PKT_HDR_SIZE) + sizeof(*pkt_data)) {
-		ksft_print_msg("Frag too short addr: %llx len: %u\n",
-			       (unsigned long long)addr, len);
-		return false;
-	}
 
-	pkt_data = data;
+	/* Offsets from here on are into the UDP payload of the sent packet. */
 	if (!bytes_processed) {
-		pkt_data += PKT_HDR_SIZE / sizeof(*pkt_data);
-		len -= PKT_HDR_SIZE;
+		if (len < udp_hdr_end)
+			goto too_short;
+		udp_data += udp_hdr_end;
+		plen -= udp_hdr_end;
+		off = pkt->payload_off;
 	} else {
-		bytes_processed -= PKT_HDR_SIZE;
+		off = pkt->payload_off + bytes_processed - udp_hdr_end;
 	}
+	first = first_word_offset(off);
+	if (first + sizeof(word) > off + plen)
+		goto too_short;
+	last = PKT_HDR_PAD + ALIGN_DOWN(off + plen - PKT_HDR_PAD, sizeof(word)) -
+	       sizeof(word);
 
-	expected_seqnum = bytes_processed / sizeof(*pkt_data);
-	seqnum = ntohl(*pkt_data) & 0xffff;
-	pkt_nb = ntohl(*pkt_data) >> 16;
-
-	if (expected_pkt_nb != pkt_nb) {
+	word = payload_word(udp_data + first - off);
+	if (word >> 16 != pkt->pkt_nb) {
 		ksft_print_msg("[%s] expected pkt_nb [%u], got pkt_nb [%u]\n",
-			       __func__, expected_pkt_nb, pkt_nb);
+			       __func__, pkt->pkt_nb, word >> 16);
 		goto error;
 	}
-	if (expected_seqnum != seqnum) {
-		ksft_print_msg("[%s] expected seqnum at start [%u], got seqnum [%u]\n",
-			       __func__, expected_seqnum, seqnum);
+	if ((word & 0xffff) != (first - PKT_HDR_PAD) / sizeof(word)) {
+		ksft_print_msg("[%s] expected seqnum at start [%zu], got seqnum [%u]\n",
+			       __func__, (first - PKT_HDR_PAD) / sizeof(word),
+			       word & 0xffff);
 		goto error;
 	}
 
-	words_to_end = len / sizeof(*pkt_data) - 1;
-	pkt_data += words_to_end;
-	seqnum = ntohl(*pkt_data) & 0xffff;
-	expected_seqnum += words_to_end;
-	if (expected_seqnum != seqnum) {
-		ksft_print_msg("[%s] expected seqnum at end [%u], got seqnum [%u]\n",
-			       __func__, expected_seqnum, seqnum);
+	word = payload_word(udp_data + last - off);
+	if ((word & 0xffff) != (last - PKT_HDR_PAD) / sizeof(word)) {
+		ksft_print_msg("[%s] expected seqnum at end [%zu], got seqnum [%u]\n",
+			       __func__, (last - PKT_HDR_PAD) / sizeof(word),
+			       word & 0xffff);
 		goto error;
 	}
 
 	return true;
 
+too_short:
+	ksft_print_msg("Frag too short addr: %llx len: %u\n",
+		       (unsigned long long)addr, len);
+	return false;
 error:
-	pkt_dump(data, len, !bytes_processed);
+	pkt_dump(data, !bytes_processed, udp_data + first - off, off + plen - first);
 	return false;
 }
 
 static bool is_pkt_valid(struct pkt *pkt, void *buffer, u64 addr, u32 frag_len, u32 len)
 {
 	if (pkt->len != len) {
+		void *data = xsk_umem__get_data(buffer, addr);
+		u32 udp_hdr_end = PKT_HDR_SIZE - PKT_HDR_PAD;
+		u32 first = first_word_offset(pkt->payload_off);
+
 		ksft_print_msg("[%s] expected packet length [%d], got length [%d]\n",
 			       __func__, pkt->len, len);
 		/* Only the first fragment, which holds the header, is at addr. */
-		pkt_dump(xsk_umem__get_data(buffer, addr), frag_len - PKT_HDR_SIZE, true);
+		if (frag_len >= udp_hdr_end + first - pkt->payload_off)
+			pkt_dump(data, true, data + udp_hdr_end + first - pkt->payload_off,
+				 frag_len - udp_hdr_end - (first - pkt->payload_off));
 		return false;
 	}
 
@@ -1204,7 +1233,7 @@ static int __receive_pkts(struct test_spec *test, struct xsk_socket_info *xsk)
 		print_verbose("Rx: addr: %lx len: %u options: %u pkt_nb: %u valid: %u\n",
 			      addr, desc->len, desc->options, pkt->pkt_nb, pkt->valid);
 
-		if (!is_frag_valid(umem, addr, desc->len, pkt->pkt_nb, pkt_len) ||
+		if (!is_frag_valid(umem, addr, desc->len, pkt, pkt_len) ||
 		    !is_offset_correct(umem, pkt, addr) || (ifobj->use_metadata &&
 		    !is_metadata_correct(pkt, umem->buffer, addr)))
 			return TEST_FAILURE;
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.h b/tools/testing/selftests/net/lib/xsk/test_xsk.h
index 872e15206b48..f899d9ba3079 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.h
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.h
@@ -201,6 +201,10 @@ struct pkt {
 	u32 pkt_nb;
 	bool valid;
 	u16 options;
+	/* Offset into the UDP payload of the sent packet at which the UDP
+	 * payload of a received packet starts, 0 but for USO segments.
+	 */
+	u32 payload_off;
 };
 
 struct pkt_stream {
-- 
2.38.1

