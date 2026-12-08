Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46EB5606A32D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 12:10:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=ifWg3o8t;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NZjY46HV
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 20CE580D9D;
	Tue,  8 Dec 2026 12:10:51 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id to8fTEZNYkS9; Tue,  8 Dec 2026 12:10:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 7A21180DA5
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796731850;
	b=njzag0c3DyaXWouHeom1NLGCS2ocbnKbwTgYsNDj6kfD7Ri0ZJiZMb9ufcEADInsvENB
	 sMm4FEiDnhzJ/OCS0rMn/l1c94Ahn9MeJvV4xKmVq3W4Pv5ulDQ+o57qv24bSN1T1dqbI
	 GZBBDJnSqh1sNKcqg5kJoSDyUpCq2HdMAjrKHWB2V35a5Di9d3okNygBhe/DFoBxKOSO9
	 vgme1KDP8DX/spyNPT3ia8BKCsyKr2fIxX257zWW+lmv4Jsbvw+3lb0gXE12Ww8sk+ydN
	 ri2FlxsY9bkzTUk8m/NFbux1w6kJreWLBkxhDGsJxxrdC7x9FgjUVv0lFJ4cYlIkGqA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731850;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=sKYMvLE6LuS2A/RffLMQYY/tfSaItVNDnykq4Iwt8CE=;
	b=KJGY5i6LRS8vzMKCzHBbsmsBvWDxDSP0LxuME/pLG7xic5zixjuliy7ABYAKtsXKmWR1
	 jy69JQVsFpAf1PG4K2GkVFxNKMD3N8k5xMSAOo2KGO+QX3WvG9kNs1rcBrH1t41xmnBZl
	 z82G6VFpObe+auLyBHlNzfSzyoF5/lDaytOjKpNhCUgrWTlm/LX+zqrsSn17Lh4Nyufxz
	 8D9Llwoy3bBW4Y7tWyLOzUsiJCm243jGzqu1njVcc9VN3dp+Ld2Y5F1jtV6pAH2+JriDf
	 qFo/4709IRTi+ehYmS1RkNLuenCyUNpZ0Ad9KG3eOfa87wvmDlESHI3umHz5VrHbO4A==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796731850;
	bh=sKYMvLE6LuS2A/RffLMQYY/tfSaItVNDnykq4Iwt8CE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=ifWg3o8tB3G407yorq1AkCkHMCQ3I7DC/JJiDONB/OmmYD3MxOR+0uW5yHnFYNcpO
	 FMQ8F5O9zVL84QVpcpb4Detx3HsJ/aGRZG+mKIggoD+lffc5y3yDd9MzdpphdyrbJI
	 +kXVvUFcPuyzvwuG4kVqNKv5rYuj/q81o770T4PHZ6qiCSZMf5SqCkMijnyGsjyEjJ
	 e8K44yQ+kakDRBKI/tvASd7lVKMqRwocYW1j9K6teYb39tmfzPDNYIiyp9WPZzDGXs
	 1MeC9uMZopsKN+MJN1w4fvtkGfBAe2+JI2LylIA4kjmZ1YyKR+W1MSu866yVSivYu7
	 p9ZpVrQLfMs+Q==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A21180DA5;
	Tue,  8 Dec 2026 12:10:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id D32631C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id D0BA0400E5
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 46kSEE97LYQr for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 12:10:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 232CE400AD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=magnus.karlsson@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=NZjY46HV
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 232CE400AD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731849; x=1828267849;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=sKYMvLE6LuS2A/RffLMQYY/tfSaItVNDnykq4Iwt8CE=;
 b=NZjY46HV970hCvW/u2pHxXGVXLTwK85OEl62i/PL+YnYmLxgbG/pQxwP
 Edj1LWwfsVeVOdXfo+Z5qrjQUKDAmgwBZuNeF+AZ06wgsf1UE4MnrjcWF
 7jQlLUQiDotU5AiMsyVlovnD/VqwZleVXrmS1ma35j6etGXHtKQa2TWUJ
 CV2osi+iWyi0YpPePDpjBookVjY+jGSfhMtIpOqZytNwQ3r4zu1Vku/vQ
 pqT6FZxCl4tJHN5cskA/X29vdo6dala6CwDB6U09h7LkSECZO+5zVSYtD
 x4MLwkcUyKDOijM+21TwDE4cEnh1BaD2Ox86opvyIB1ddlxOQo8bEvgpL w==;
X-CSE-ConnectionGUID: aUGV0XzmSemb1QLykmAIDA==
X-CSE-MsgGUID: 7glkNCorToOAPe5kl9XDgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5692998"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5692998"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:10:49 -0800
X-CSE-ConnectionGUID: WRgtWY5eRa2tUPocBq+30w==
X-CSE-MsgGUID: B9+iH88bTaKR+yrhHBUTQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14837529"
Received: from boxer.igk.intel.com ([10.102.20.173])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 04:10:45 -0800
From: Magnus Karlsson <magnus.karlsson@intel.com>
To: netdev@vger.kernel.org, magnus.karlsson@intel.com,
 magnus.karlsson@gmail.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, bjorn@kernel.org,
 kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Subject: [PATCH net-next v2 07/11] selftests: xsk: send packets with Tx
 metadata
Date: Tue,  8 Dec 2026 13:09:55 +0100
Message-Id: <20261208120959.1194255-8-magnus.karlsson@intel.com>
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

The TX endpoint cannot send packets with Tx metadata, which offloads
such as checksum offload and USO are requested through.

Add tx_metadata_len to struct xsk_umem_info, which creates the UMEM
with room for that much Tx metadata in front of each descriptor, and
tx_meta to struct pkt_stream, a function that writes the Tx metadata of
each valid packet of the stream. __send_pkts() calls it once the
headers of the packet have been generated, so that it can also change
them, and sets XDP_TX_METADATA on the first descriptor of the packet.

No packet stream sets tx_meta yet.

Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
---
 tools/testing/selftests/net/lib/xsk/test_xsk.c | 13 +++++++++++++
 tools/testing/selftests/net/lib/xsk/test_xsk.h | 13 +++++++++++++
 2 files changed, 26 insertions(+)

diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
index b1b6a248e333..75eb4ee929ce 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c
@@ -263,6 +263,11 @@ int xsk_configure_umem(struct ifobject *ifobj, struct xsk_umem_info *umem, void
 	if (umem->unaligned_mode)
 		cfg.flags |= XDP_UMEM_UNALIGNED_CHUNK_FLAG;
 
+	if (umem->tx_metadata_len) {
+		cfg.flags |= XDP_UMEM_TX_METADATA_LEN;
+		cfg.tx_metadata_len = umem->tx_metadata_len;
+	}
+
 	ret = xsk_umem__create(&umem->umem, buffer, size,
 			       &umem->fq, &umem->cq, &cfg);
 	if (ret)
@@ -1464,6 +1469,14 @@ static int __send_pkts(struct ifobject *ifobject, struct xsk_socket_info *xsk,
 			if (pkt->valid)
 				pkt_generate(xsk, umem, tx_desc->addr, tx_desc->len, total_len,
 					     pkt->pkt_nb, bytes_written);
+			if (!bytes_written && pkt->valid && pkt_stream->tx_meta) {
+				void *data = xsk_umem__get_data(umem->buffer, tx_desc->addr);
+				struct xsk_tx_metadata *meta = data - umem->tx_metadata_len;
+
+				memset(meta, 0, umem->tx_metadata_len);
+				pkt_stream->tx_meta(meta, data, pkt, total_len);
+				tx_desc->options |= XDP_TX_METADATA;
+			}
 			bytes_written += tx_desc->len;
 
 			print_verbose("Tx addr: %llx len: %u options: %u pkt_nb: %u\n",
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.h b/tools/testing/selftests/net/lib/xsk/test_xsk.h
index 025a7c1c9275..67bf15c43925 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.h
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.h
@@ -118,6 +118,8 @@ struct xsk_umem_info {
 	u32 frame_size;
 	u32 fill_size;
 	u32 comp_size;
+	/* Room for Tx metadata in front of each Tx descriptor, 0 for none */
+	u32 tx_metadata_len;
 	bool unaligned_mode;
 };
 
@@ -212,6 +214,13 @@ struct pkt {
 	u32 extra_rx_pkts;
 };
 
+/* Write the Tx metadata of a packet, which is in front of data, the first
+ * frag with the generated headers. It can also change the headers. len is
+ * the length of the packet.
+ */
+typedef void (*tx_meta_func_t)(struct xsk_tx_metadata *meta, void *data,
+			       const struct pkt *pkt, u32 len);
+
 struct pkt_stream {
 	u32 nb_pkts;
 	u32 current_pkt_nb;
@@ -219,6 +228,10 @@ struct pkt_stream {
 	u32 max_pkt_len;
 	u32 nb_rx_pkts;
 	u32 nb_valid_entries;
+	/* Sends each valid packet with Tx metadata. The UMEM must then have
+	 * room for struct xsk_tx_metadata in front of every descriptor.
+	 */
+	tx_meta_func_t tx_meta;
 	bool verbatim;
 };
 
-- 
2.38.1

