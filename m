Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5968606A333
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 12:11:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=HoJb+CdJ;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Nh2/hgUL
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id C9582405DA;
	Tue,  8 Dec 2026 12:11:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id Q23GtzNsmL4f; Tue,  8 Dec 2026 12:11:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 03DAF405E5
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796731863;
	b=MFrtqTWo2VaawWlB0hxUwlHAZUzViLkZMda/eEhUZKKeP+B7tWzxOQW+8CMraHRc0UfM
	 N+XnQ6RIr71lQuzt+FUIcjVEI4Gk5y/hJqRa9dS+Aj87ojgB85lpgc/Fl0A2zz0dn6x6/
	 sNea2Gzhlu1LiefbeC2lve20UiIb/UJxQxN3WHy9qe5XtTJarD7VJuD+EA3as7xUG2Xun
	 XtYAx66qqbAvIF2N4ACFydLKDW9720j2D8QcbBZiiIbzgjaQFx/glu8hvcDZ2T2EjcQ4x
	 oXEmZeFAfbsP9shAlP6WLmbuiiocVS1Z62mICZRX0W6W4uh1ltl6l2WkqRXa9H7pcjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731863;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=+wHt/2wIQbc571df2/8UgM8Gp1OWcwLRdFe2fQlyoPU=;
	b=FzTwSP+FAuimSjMkXLNyv98F5B21cN0ppYzRet25uvsT9N/QYZDP/lKTANY49xO5DL+I
	 kxtCorwAv98ZyEThCUraW5cQ73pwiq0ojoF7+7hvToNDElIrcxnM9qFPhqkbQyj6PLw6a
	 mRrtvzjQhZ+1ckOTczHi6UJwmSCEd0cQJZF4kuQAo4gCZ5JASizsPPtsaTIsjo9YrSosW
	 i3LvFmMr2ZgU1eCavNiBPwMvM6gOeiy0RZerMFxXAe+njeehu3B6GoIbZYC3kKD6frka4
	 VaHwr7/lR8o6rK9K0Z6zlvd6RdLtrZv2GtyppSryW7lj3I/scPpWLOvPG5hIuZ2j0BA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796731863;
	bh=+wHt/2wIQbc571df2/8UgM8Gp1OWcwLRdFe2fQlyoPU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=HoJb+CdJgCFFwK+djG0iPlzC5q19qECop9zZPJYFTtLuM0yLTRLNwxsFP9U5Kczod
	 yI4WTuK5Xct65QBYNK5S7bYbC4VO10KF1a3h54dSBxsJ0uASaNlzKyTFBMxzI3zRs3
	 vH5LrmARen4nnZqvwStwfquhh9ZHC4iua3LVsa+rygfWhinWXckcSu8i/owJEDZf78
	 4tYZk1670sXPuKl+FRccpr58xUmB36TVbWs7pOcANlGKO61EPyDZC8Ud8eKdmWEx/D
	 LU1AXDEvIPANJXrSdBAbsXPGK0YzZqZKDOZqM59bnBbSfTXl3YpI3JvV87nwTdZt4f
	 WMqlW8OPVmvdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 03DAF405E5;
	Tue,  8 Dec 2026 12:11:03 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 6BBF025C
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:11:01 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 5D68F400E5
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:11:01 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id hiMlum96C1Gc for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 12:11:00 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 487A4400AD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=magnus.karlsson@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=Nh2/hgUL
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 487A4400AD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:11:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731861; x=1828267861;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=+wHt/2wIQbc571df2/8UgM8Gp1OWcwLRdFe2fQlyoPU=;
 b=Nh2/hgULLBVp3me/vulXWPTxYV0SZhcwmZiBqhDqiO6kI7SwYEHdHyMa
 u3JLnZP60TOV9rHacVUT/WOI2eFVn0KkifkjcqVSp8M5FgimxjAKXEcwl
 uhVMKZZ/eNYpapk5rO+YqfTORkUVUdaOiyK+jJ3lWIBsIbAa5O60uVSQw
 sIZ7Wr/gEC4Kav7Io37oiCC0tUXwgB3V1m19Wf7fmctgWxc6e8NcY4mwY
 9TZZeQ6nLq5X2rI2WVJEB4eq3nZ8J+vI8CnxuwW6mUiKpm7Mvwj4PRNcP
 kQsKu0JXsLgM+MUCnmiGle2QpNZIuc/IwehhFgISjta3TDCQX6A8UfoX7 A==;
X-CSE-ConnectionGUID: jHhQNxknQMS8pe3EB/FL8g==
X-CSE-MsgGUID: SnNwwt1jR62mRpG7sx33xQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5693030"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5693030"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:11:00 -0800
X-CSE-ConnectionGUID: ZiBEjbpdT/iJF6ceg2enpw==
X-CSE-MsgGUID: BQKNp76gT+6/zL8AgEcKFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14837566"
Received: from boxer.igk.intel.com ([10.102.20.173])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 04:10:56 -0800
From: Magnus Karlsson <magnus.karlsson@intel.com>
To: netdev@vger.kernel.org, magnus.karlsson@intel.com,
 magnus.karlsson@gmail.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, bjorn@kernel.org,
 kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Subject: [PATCH net-next v2 10/11] selftests: xsk: add USO cases
Date: Tue,  8 Dec 2026 13:09:58 +0100
Message-Id: <20261208120959.1194255-11-magnus.karlsson@intel.com>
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

Add two cases that send USO requests and check the segments that they
arrive as, listed with the tx and tx-skb roles, so that a hardware run
tests the device sending in zero-copy and copy mode:

  USO: single-buffer requests that take one, two and three segments of
  1400 bytes of UDP payload, the one-segment request being sent as an
  ordinary checksum offload request.

  USO_MULTI_BUFF: requests of five and six segments in two and three
  descriptors, which in zero-copy mode needs an xdp-zc-max-segs of
  three.

The TX stream has an entry per descriptor, each request with Tx
metadata for USO, its UDP checksum field seeded with the sum of the
pseudo header of the request, and room for the metadata in front of
every descriptor, which the kernel takes in front of each. The RX
stream has an entry per segment, with the offset of its UDP payload in
that of the request, and checks the headers of each segment. A segment
size that is a multiple of 4 makes every segment start at the same
offset into a payload word as the request, and the requests leave at
least 18 bytes in their last segment, so that no IPv4 segment is padded
up to the minimum Ethernet frame.

As the kernel drops an invalid request rather than fail the send, the TX
endpoint also checks that tx_invalid_descs stays at zero.

xsk.py skips the USO cases if NETIF has tx-udp-segmentation off, or
does not report tx-uso-zc in zero-copy mode, and turns off
rx-udp-gro-forwarding and rx-gro-list on the remote interface, which
could merge the segments again before its XDP program sees them.

USO cannot be tested on veth, as veth does not segment packets: it
passes a GSO skb whole to its peer, and stops offering segmentation
once the peer has a native XDP program. Over veth, the USO cases are
therefore expected failures without being run.

Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
---
 tools/testing/selftests/drivers/net/xsk.py    |  42 +++-
 .../testing/selftests/net/lib/xsk/test_xsk.c  | 181 ++++++++++++++++++
 .../testing/selftests/net/lib/xsk/test_xsk.h  |   9 +
 3 files changed, 227 insertions(+), 5 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/xsk.py b/tools/testing/selftests/drivers/net/xsk.py
index c24d30f77f43..3e0c78182ccd 100755
--- a/tools/testing/selftests/drivers/net/xsk.py
+++ b/tools/testing/selftests/drivers/net/xsk.py
@@ -18,11 +18,11 @@ busy polling.
 Without NETIF, the interfaces are a veth pair with the remote end in a
 network namespace of its own. Each case runs with the local endpoint
 receiving in SKB and in DRV mode, e.g. test_xsk.drv_SEND_RECEIVE. The cases
-in VETH_XFAIL cannot pass over veth and are expected failures without being
-run. Only the initial network namespace has the net.core.max_skb_frags
-sysctl, so the remote endpoint assumes the default of 17. The cases in
-TAILROOM_CASES size the UMEM tailroom of each endpoint by its own value, so
-they are expected failures if the sysctl is not 17.
+in VETH_XFAIL and the USO cases cannot pass over veth and are expected
+failures without being run. Only the initial network namespace has the
+net.core.max_skb_frags sysctl, so the remote endpoint assumes the default of
+17. The cases in TAILROOM_CASES size the UMEM tailroom of each endpoint by
+its own value, so they are expected failures if the sysctl is not 17.
 
 With NETIF, the local endpoint runs once in each role that a case lists: in
 zero-copy mode for rx and tx, e.g. test_xsk.rx_SEND_RECEIVE, and sending in
@@ -37,6 +37,10 @@ ethtool -G.
 
 The UNALIGNED cases need 32 huge pages of 2 MiB on both hosts, and are
 expected failures without them.
+
+The USO cases send USO requests from the DUT. They need tx-udp-segmentation
+on NETIF, and tx-uso-zc in zero-copy mode. Each case turns UDP GRO off on
+the remote interface, which could merge the segments again.
 """
 
 import re
@@ -103,6 +107,13 @@ VETH_XFAIL = {
 TAILROOM_CASES = ("STAT_RX_DROPPED",)
 # The role of a local endpoint that sends in copy mode on a NIC
 TX_SKB = "tx-skb"
+# The prefix of the names of the cases that send USO requests. USO cannot be
+# tested on veth, as veth does not segment packets: it passes a GSO packet
+# whole to its peer, and offers no segmentation once the peer has a native
+# XDP program.
+USO_PREFIX = "USO"
+# Remote features that can merge the segments of a USO request again
+UDP_GRO_FEATURES = ("rx-udp-gro-forwarding", "rx-gro-list")
 
 
 @dataclass
@@ -183,6 +194,8 @@ def _setup_veth(case):
     max_skb_frags = _max_skb_frags()
     reason = VETH_XFAIL.get((case.mode, case.name),
                             VETH_XFAIL.get((None, case.name)))
+    if not reason and case.name.startswith(USO_PREFIX):
+        reason = "veth does not segment packets"
     if not reason and case.name in TAILROOM_CASES and \
        max_skb_frags != DEFAULT_SKB_FRAGS:
         reason = (f"the remote endpoint takes max_skb_frags as "
@@ -281,6 +294,23 @@ def _setup_nic(cfg, case, udp_port, ctrl_port):
     return queue, _max_skb_frags() + 1
 
 
+def _setup_uso(cfg, case):
+    """Skip a USO case that the DUT cannot run, and turn UDP GRO off on the
+    remote interface until the case ends."""
+    feat = ethtool(f"-k {cfg.ifname}", json=True)[0]
+    if not feat.get("tx-udp-segmentation", {}).get("active"):
+        raise KsftSkipEx(f"tx-udp-segmentation is off on {cfg.ifname}")
+    if case.mode == "zc":
+        dev = cfg.netnl.dev_get({"ifindex": cfg.ifindex})
+        if "tx-uso-zc" not in dev.get("xsk-features", []):
+            raise KsftSkipEx(f"{cfg.ifname} does not report tx-uso-zc")
+
+    feat = ethtool(f"-k {cfg.remote_ifname}", json=True, host=cfg.remote)[0]
+    set_ethtool_feat(cfg.remote_ifname, feat,
+                     {name: False for name in UDP_GRO_FEATURES if name in feat},
+                     host=cfg.remote)
+
+
 def _next_hop_mac(cfg, addr, peer_mac, ifname, host=None):
     """Return the MAC address that host sends packets for addr to: peer_mac
     if addr is on link, else the MAC address of the gateway."""
@@ -378,6 +408,8 @@ def _test(cfg, case, busy_poll):
     else:
         timeout, xsk_timeout = NIC_CASE_TIMEOUT, NIC_XSK_TIMEOUT
         queue, max_frags = _setup_nic(cfg, case, udp_port, ctrl_port)
+        if case.name.startswith(USO_PREFIX):
+            _setup_uso(cfg, case)
 
     if busy_poll:
         # So that SO_PREFER_BUSY_POLL of xskxceiver -b keeps the IRQs masked.
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.c b/tools/testing/selftests/net/lib/xsk/test_xsk.c
index 62b99af7b6a7..00d04663b28f 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.c
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.c
@@ -2663,6 +2663,187 @@ int testapp_too_many_frags(struct test_spec *test)
 	return ret;
 }
 
+/* Payload bytes of a USO request in each output segment, a multiple of 4,
+ * so that each segment starts at the same offset into a payload word as the
+ * request does.
+ */
+#define USO_SEGMENT_SIZE	1400
+#define USO_NB_PKTS		1024
+#define USO_NB_PKTS_MB		256
+#define USO_META_LEN		sizeof(struct xsk_tx_metadata)
+/* Longest descriptor, which leaves room for the Tx metadata in its buffer */
+#define USO_MAX_DESC_LEN	(XSK_UMEM__DEFAULT_FRAME_SIZE - USO_META_LEN)
+/* The most descriptors that a request takes */
+#define USO_MAX_DESCS		3
+
+/* A USO request of words payload words, sent in nb_frags descriptors. Each
+ * descriptor but the last has the length in desc_len, and the last one the
+ * rest of the request.
+ */
+struct uso_req {
+	u32 words;
+	u32 nb_frags;
+	u32 desc_len[USO_MAX_DESCS - 1];
+};
+
+/* The UDP payload of a request starts with PKT_HDR_PAD bytes. These leave
+ * a last segment of at least 18 bytes, so that no IPv4 segment is padded up
+ * to the minimum Ethernet frame, and take one, two, two and three segments.
+ */
+static const struct uso_req uso_reqs[] = {
+	{349, 1}, {355, 1}, {699, 1}, {1000, 1},
+};
+
+/* Requests of six and five segments, in two and three descriptors */
+static const struct uso_req uso_mb_reqs[] = {
+	{2000, 2, {USO_MAX_DESC_LEN}}, {1500, 3, {1024, 2048}},
+};
+
+/* The UDP checksum field of a USO request holds the sum of the pseudo
+ * header of the request, which is not complemented.
+ */
+static u16 uso_csum_seed(u32 udp_len)
+{
+	u32 addr_len = flow_family == AF_INET6 ? sizeof(flow_src.v6) :
+						 sizeof(flow_src.v4);
+	u32 sum;
+
+	sum = csum_add(0, &flow_src, addr_len);
+	sum = csum_add(sum, &flow_dst, addr_len);
+	return ~csum_fold(sum + IPPROTO_UDP + udp_len);
+}
+
+static void uso_tx_meta(struct xsk_tx_metadata *meta, void *data,
+			const struct pkt *pkt, u32 len)
+{
+	u32 thoff = PKT_HDR_SIZE - PKT_HDR_PAD - sizeof(struct udphdr);
+	struct udphdr *udp = data + thoff;
+
+	meta->flags = XDP_TXMD_FLAGS_USO | XDP_TXMD_FLAGS_CHECKSUM;
+	meta->request.csum_start = thoff;
+	meta->request.csum_offset = offsetof(struct udphdr, check);
+	meta->request.segment_size = USO_SEGMENT_SIZE;
+	meta->request.network_offset = sizeof(struct ethhdr);
+	udp->check = uso_csum_seed(len - thoff);
+}
+
+/* Replace the streams with nb_pkts USO requests, request i taking the form
+ * of reqs[i % nb_reqs]. The TX stream has an entry per descriptor, and the
+ * RX stream one per segment, each with the headers of the request in front
+ * of its part of the UDP payload.
+ */
+static int pkt_stream_uso(struct test_spec *test, const struct uso_req *reqs,
+			  u32 nb_reqs, u32 nb_pkts)
+{
+	u32 hdr_len = PKT_HDR_SIZE - PKT_HDR_PAD, nb_tx = 0, nb_rx = 0;
+	struct pkt_stream *tx, *rx;
+	struct pkt *tx_pkt, *rx_pkt;
+	u32 i, j;
+
+	for (i = 0; i < nb_pkts; i++) {
+		const struct uso_req *req = &reqs[i % nb_reqs];
+
+		nb_tx += req->nb_frags;
+		nb_rx += ceil_u32(PKT_HDR_PAD + req->words * sizeof(u32),
+				  USO_SEGMENT_SIZE);
+	}
+
+	tx = __pkt_stream_alloc(nb_tx);
+	rx = __pkt_stream_alloc(nb_rx);
+	if (!tx || !rx) {
+		pkt_stream_delete(tx);
+		pkt_stream_delete(rx);
+		return -ENOMEM;
+	}
+
+	tx_pkt = tx->pkts;
+	rx_pkt = rx->pkts;
+	for (i = 0; i < nb_pkts; i++) {
+		const struct uso_req *req = &reqs[i % nb_reqs];
+		u32 payload = PKT_HDR_PAD + req->words * sizeof(u32);
+		u32 segs = ceil_u32(payload, USO_SEGMENT_SIZE);
+		u32 left = hdr_len + payload;
+
+		for (j = 0; j < req->nb_frags; j++, tx_pkt++) {
+			tx_pkt->len = j < req->nb_frags - 1 ? req->desc_len[j] : left;
+			left -= tx_pkt->len;
+			/* The kernel takes Tx metadata room in front of each descriptor. */
+			tx_pkt->offset = USO_META_LEN;
+			tx_pkt->pkt_nb = i;
+			tx_pkt->valid = true;
+			tx_pkt->options = left ? XDP_PKT_CONTD : 0;
+			tx_pkt->extra_rx_pkts = segs - 1;
+			tx->max_pkt_len = max(tx->max_pkt_len, tx_pkt->len);
+		}
+
+		for (j = 0; j < segs; j++, rx_pkt++) {
+			rx_pkt->payload_off = j * USO_SEGMENT_SIZE;
+			rx_pkt->len = hdr_len + min_t(u32, USO_SEGMENT_SIZE,
+						      payload - rx_pkt->payload_off);
+			rx_pkt->pkt_nb = i;
+			rx_pkt->valid = true;
+			rx->max_pkt_len = max(rx->max_pkt_len, rx_pkt->len);
+		}
+	}
+
+	tx->nb_valid_entries = nb_tx;
+	tx->verbatim = true;
+	tx->tx_meta = uso_tx_meta;
+	rx->nb_valid_entries = nb_rx;
+	rx->check_hdrs = true;
+
+	test->ifobj_tx->xsk->pkt_stream = tx;
+	test->ifobj_rx->xsk->pkt_stream = rx;
+	test->ifobj_tx->xsk->umem->tx_metadata_len = USO_META_LEN;
+	return 0;
+}
+
+/* The kernel drops an invalid USO request and counts it in
+ * tx_invalid_descs, which then is the only sign of it on the TX endpoint.
+ */
+static int validate_tx_no_invalid_descs(struct ifobject *ifobject)
+{
+	struct xdp_statistics stats;
+
+	if (get_xsk_stats(ifobject->xsk->xsk, &stats))
+		return TEST_FAILURE;
+	if (stats.tx_invalid_descs) {
+		ksft_print_msg("[%s] %llu descriptors were rejected as invalid\n",
+			       __func__, (unsigned long long)stats.tx_invalid_descs);
+		return TEST_FAILURE;
+	}
+	return TEST_PASS;
+}
+
+int testapp_uso(struct test_spec *test)
+{
+	if (pkt_stream_uso(test, uso_reqs, ARRAY_SIZE(uso_reqs), USO_NB_PKTS))
+		return TEST_FAILURE;
+	test->ifobj_tx->validation_func = validate_tx_no_invalid_descs;
+	return testapp_validate_traffic(test);
+}
+
+int testapp_uso_mb(struct test_spec *test)
+{
+	u32 i, max_frags = 0;
+
+	for (i = 0; i < ARRAY_SIZE(uso_mb_reqs); i++)
+		max_frags = max(max_frags, uso_mb_reqs[i].nb_frags);
+	if (test->mode == TEST_MODE_ZC &&
+	    xsk_get_cap(test, xdp_zc_max_segs) < max_frags) {
+		ksft_print_msg("Zero-copy takes fewer than %u frags per packet.\n",
+			       max_frags);
+		return TEST_SKIP;
+	}
+
+	test->ifobj_tx->bind_flags |= XDP_USE_SG;
+	if (pkt_stream_uso(test, uso_mb_reqs, ARRAY_SIZE(uso_mb_reqs),
+			   USO_NB_PKTS_MB))
+		return TEST_FAILURE;
+	test->ifobj_tx->validation_func = validate_tx_no_invalid_descs;
+	return testapp_validate_traffic(test);
+}
+
 int xsk_load_xdp_programs(struct ifobject *ifobj)
 {
 	ifobj->xdp_progs = xsk_xdp_progs__open_and_load();
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.h b/tools/testing/selftests/net/lib/xsk/test_xsk.h
index e22149762738..837ec186ac8a 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.h
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.h
@@ -320,6 +320,8 @@ int testapp_tx_queue_consumer(struct test_spec *test);
 int testapp_unaligned_inv_desc(struct test_spec *test);
 int testapp_unaligned_inv_desc_4001_frame(struct test_spec *test);
 int testapp_unaligned_inv_desc_mb(struct test_spec *test);
+int testapp_uso(struct test_spec *test);
+int testapp_uso_mb(struct test_spec *test);
 int testapp_xdp_drop(struct test_spec *test);
 int testapp_xdp_metadata(struct test_spec *test);
 int testapp_xdp_metadata_mb(struct test_spec *test);
@@ -387,6 +389,12 @@ static const struct test_spec generic_tests[] = {
 	{.name = "TX_QUEUE_CONSUMER", .test_func = testapp_tx_queue_consumer},
 };
 
+/* Tests of UDP segmentation offload (USO), which send USO requests */
+static const struct test_spec hw_uso_tests[] = {
+	{.name = "USO", .test_func = testapp_uso},
+	{.name = "USO_MULTI_BUFF", .test_func = testapp_uso_mb},
+};
+
 /* A test ID is the index of the test in these arrays taken in order. */
 static const struct test_group {
 	const struct test_spec *tests;
@@ -399,6 +407,7 @@ static const struct test_group {
 	{hw_rx_tests, ARRAY_SIZE(hw_rx_tests), true, false},
 	{hw_tx_tests, ARRAY_SIZE(hw_tx_tests), false, true},
 	{generic_tests, ARRAY_SIZE(generic_tests), false, false},
+	{hw_uso_tests, ARRAY_SIZE(hw_uso_tests), false, true, true},
 };
 
 
-- 
2.38.1

