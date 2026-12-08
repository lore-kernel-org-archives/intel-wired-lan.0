Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0860B606A330
	for <intel-wired-lan@archiver.kernel.org>; Tue,  8 Dec 2026 12:11:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=oJ62RiWl;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LlF2q+PM
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id DF8EB405CD;
	Tue,  8 Dec 2026 12:10:59 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id huGFFHvEkG1j; Tue,  8 Dec 2026 12:10:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1CEF1405DA
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796731859;
	b=aZJrU3A6M+LQYfheX+mfML5RKILWwtJP8pgufCCW8Lw8ZDNswu+K7MIciYZHUX2jgu6z
	 kgstJ1FGSHIgGvF46PisuFBwhdRNWUR8HOrHIi08g+aZhZtGXRdwXYeBMb6edl24MFIVp
	 m+WoQlBp9RnHzHALATxjHxJcs/rjqusyiU0G4YHaNnOPxEXNLPfKlB8amNXmaxxVGo/lP
	 hJg7zROIwaCpXvzR6D10bZOddK4Y36YXqWL+znuaFyLuwtsgDQ8axjcTUWaCqkREUWsUl
	 XObJd9WCNyV7LDjk6FFoY8XkT1rlpp/4BiJY/Mzp3dyiIa6MHstxA0qjBDEIcLnDANA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796731859;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-IronPort-AV:
	 X-IronPort-AV:Received:X-CSE-ConnectionGUID:X-CSE-MsgGUID:X-ExtLoop1:
	 X-IronPort-AV:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=Ji1UWWbIQbll3x/oCZt6gy4wNRRR7vpmvHS4SE++zpo=;
	b=ly8UsyUWpBQwAvG75P5fZs/5K/4utD05gYVaX8ZDfAMJ44rgS6ADZQDEmayPon+0Ggjb
	 AmLI3HDevt3JTEKzPJgf1HPXcwNpFGZYFjzif4/No120jWZwKbP0rhfMPPOezXll3rljc
	 BSPAmGj+dYQ7neR+VKWL6s579ebfZzDCYIbOS/oBCMCJRlydWBlbvSzPTbNsPRRxSsB48
	 bRMbwYPDXGdiFRgzVLYv/2xegUOjXoEN8IkB7kv200P8WsiEyfW3NDZ74t4gpcL6Vow5j
	 +Iqh/hrv3fryTjSHUYhNCOvExd55nYvgzR7g5RjgZwG9uqNWxKLR26XjkIu0pqytRAA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796731859;
	bh=Ji1UWWbIQbll3x/oCZt6gy4wNRRR7vpmvHS4SE++zpo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=oJ62RiWly+UMWNH62eIhoGug3tiRZf5YXWjTtQ6LlPKUVWopWHXZ+b36sv8pRxC8v
	 bJbXq9pdNUUPftgz4Jkf24WBC8FIL5tKGIoeEsBAlSSUGwU2zhiL3tAUJLndt9GDZm
	 f+1QRAGLaxxSNBRjX6pYS5WB4idaVcQi5WAyyjt9I5qA0/Uw29tfy6LbAqyzKGT47c
	 Yf4amhJ+DivJtmWLCW7R4Om/+eRCzHf9yx+DMewUARP0sEFqxoW4sxv0aiB6HMmcHC
	 USe15dJQyriPck+rX6zWLJsNfKw2OoyJit4LZKU3lVNT4BX7+RQKE4gcKXQsy/hZNk
	 riTF3uwi7ftZQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1CEF1405DA;
	Tue,  8 Dec 2026 12:10:59 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [IPv6:2605:bc80:3010::133])
 by lists1.osuosl.org (Postfix) with ESMTP id 65C8E1C6
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:57 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 57ADB400E5
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:57 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g0ODkvDQ8zgJ for <intel-wired-lan@lists.osuosl.org>;
 Tue,  8 Dec 2026 12:10:56 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 6D88D400AD
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=192.198.163.19
Received-SPF: None (mailfrom) identity=mailfrom; client-ip=192.198.163.19;
 helo=mgamail.intel.com; envelope-from=magnus.karlsson@intel.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org;
 dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com
 header.a=rsa-sha256 header.s=Intel header.b=LlF2q+PM
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 6D88D400AD
 for <intel-wired-lan@lists.osuosl.org>; Tue,  8 Dec 2026 12:10:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731857; x=1828267857;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Ji1UWWbIQbll3x/oCZt6gy4wNRRR7vpmvHS4SE++zpo=;
 b=LlF2q+PMV5Zv1Y3KUewFxF9wxYttxuOmza6osG2B28Su/zdeulTnsvgu
 anj1uN6s8CD5dQD/2CeSzYdu5XqpZoWbYYAE7ikZHZQ9Nx8ND0R6pcMVc
 rQSPNH1PkbqJ4O3chkkgU/vhLtYX+pzfEqzLKDS1Ft3/xdWn0338x9Pm6
 PFwvfrCGRHw6xF3x+H817pXsMQKCFyYYKhH4i0V7eO5g0gyOnj0A6kb3i
 qTG9hcSM5r5JBAd9ze07N2JoZU4wuJ3PECd/gcBzwFMq1BWKWEsSmrGhY
 kDUs4HqykCzQLHq5ZBYXMGPXYep9R6Kv6CSEB6nQZ1q65ZFvlRkQbevsD w==;
X-CSE-ConnectionGUID: R9k9c3uXQ5OPXI01mo3j+g==
X-CSE-MsgGUID: j2PPz9D+RF6cO4Uldexmxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5693020"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5693020"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:10:56 -0800
X-CSE-ConnectionGUID: EoU4dQWfSJi50cU8PBwV0w==
X-CSE-MsgGUID: B36mTKu7RbOtBT4Vx88n7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14837554"
Received: from boxer.igk.intel.com ([10.102.20.173])
 by orviesa003.jf.intel.com with ESMTP; 08 Dec 2026 04:10:52 -0800
From: Magnus Karlsson <magnus.karlsson@intel.com>
To: netdev@vger.kernel.org, magnus.karlsson@intel.com,
 magnus.karlsson@gmail.com, maciej.fijalkowski@intel.com, sdf@fomichev.me,
 davem@davemloft.net, edumazet@kernel.org, kuba@kernel.org,
 pabeni@redhat.com, horms@kernel.org, bjorn@kernel.org,
 kerneljasonxing@gmail.com
Cc: intel-wired-lan@lists.osuosl.org, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, jacob.e.keller@intel.com
Subject: [PATCH net-next v2 09/11] selftests: drv-net: let xsk cases also run
 with a copy-mode sender
Date: Tue,  8 Dec 2026 13:09:57 +0100
Message-Id: <20261208120959.1194255-10-magnus.karlsson@intel.com>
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

A hardware run of xsk.py gives each role that a case lists to the local
endpoint in zero-copy mode. A feature that copy mode also hands to the
device, such as USO, which AF_XDP passes to the driver as a GSO skb,
needs a run with the local endpoint sending in copy mode as well.

Let a test group set hw_tx_skb, for which xskxceiver -l lists the
tx-skb role. xsk.py runs a case with that role, on a NIC, with the
local endpoint sending in SKB mode. A copy-mode endpoint needs no
zero-copy support, and takes net.core.max_skb_frags + 1 frags per
packet, as over veth.

No test group sets hw_tx_skb yet. The USO cases that the next patch
adds are the first to do so, e.g. test_xsk.tx_skb_USO.

Signed-off-by: Magnus Karlsson <magnus.karlsson@intel.com>
---
 tools/testing/selftests/drivers/net/xsk.py    | 50 ++++++++++++-------
 .../testing/selftests/net/lib/xsk/test_xsk.h  |  5 +-
 .../selftests/net/lib/xsk/xskxceiver.c        |  5 +-
 3 files changed, 40 insertions(+), 20 deletions(-)

diff --git a/tools/testing/selftests/drivers/net/xsk.py b/tools/testing/selftests/drivers/net/xsk.py
index ebde81fa5140..c24d30f77f43 100755
--- a/tools/testing/selftests/drivers/net/xsk.py
+++ b/tools/testing/selftests/drivers/net/xsk.py
@@ -24,8 +24,9 @@ sysctl, so the remote endpoint assumes the default of 17. The cases in
 TAILROOM_CASES size the UMEM tailroom of each endpoint by its own value, so
 they are expected failures if the sysctl is not 17.
 
-With NETIF, the local endpoint runs in zero-copy mode once in each role that
-a case lists, e.g. test_xsk.rx_SEND_RECEIVE. It binds to the last queue of
+With NETIF, the local endpoint runs once in each role that a case lists: in
+zero-copy mode for rx and tx, e.g. test_xsk.rx_SEND_RECEIVE, and sending in
+copy mode for tx-skb, e.g. test_xsk.tx_skb_USO. It binds to the last queue of
 NETIF, which each case takes out of RSS, as a TX endpoint in zero-copy mode
 fills no RX buffers, so its queue drops what it receives. ntuple rules steer
 the test flow to the queue of the receiving endpoint, and the control
@@ -100,6 +101,8 @@ VETH_XFAIL = {
 # Cases not in VETH_XFAIL that size the UMEM tailroom by
 # net.core.max_skb_frags.
 TAILROOM_CASES = ("STAT_RX_DROPPED",)
+# The role of a local endpoint that sends in copy mode on a NIC
+TX_SKB = "tx-skb"
 
 
 @dataclass
@@ -119,10 +122,12 @@ def _get_cases(cfg):
     0: SEND_RECEIVE rx tx
     9: POLL_RX rx
     33: BIDIRECTIONAL
+    36: USO tx tx-skb
     """
     ret = []
     out = cmd([str(cfg.bin_local), "-l"]).stdout
-    cases = re.findall(r"^(\d+): (\w+)((?: rx| tx)*)$", out, re.MULTILINE)
+    cases = re.findall(r"^(\d+): (\w+)((?: rx| tx| tx-skb)*)$", out,
+                       re.MULTILINE)
     if cfg.sw_drv:
         for mode in ("skb", "drv"):
             for test_id, name, _ in cases:
@@ -131,9 +136,13 @@ def _get_cases(cfg):
         return ret
 
     for test_id, name, roles in cases:
-        for direction in roles.split():
-            case = Case("zc", direction, int(test_id), name)
-            ret.append(KsftNamedVariant(f"{direction}_{name}", case))
+        for role in roles.split():
+            if role == TX_SKB:
+                case = Case("skb", "tx", int(test_id), name)
+            else:
+                case = Case("zc", role, int(test_id), name)
+            ret.append(KsftNamedVariant(f"{role.replace('-', '_')}_{name}",
+                                        case))
     return ret
 
 
@@ -158,16 +167,20 @@ def _reserve_hugepages(host=None):
         raise KsftXfailEx("no huge pages")
 
 
-def _setup_veth(case):
-    """Return the frags per packet of the endpoints over veth, or report a
-    case that cannot pass over veth as an expected failure without running
-    it."""
+def _max_skb_frags():
+    """Return net.core.max_skb_frags, or what xskxceiver takes without it."""
     try:
         with open(MAX_SKB_FRAGS, encoding="utf-8") as fp:
-            max_skb_frags = int(fp.read())
+            return int(fp.read())
     except OSError:
-        max_skb_frags = DEFAULT_SKB_FRAGS
+        return DEFAULT_SKB_FRAGS
+
 
+def _setup_veth(case):
+    """Return the frags per packet of the endpoints over veth, or report a
+    case that cannot pass over veth as an expected failure without running
+    it."""
+    max_skb_frags = _max_skb_frags()
     reason = VETH_XFAIL.get((case.mode, case.name),
                             VETH_XFAIL.get((None, case.name)))
     if not reason and case.name in TAILROOM_CASES and \
@@ -228,12 +241,12 @@ def _steer(cfg, queue, udp_port, ctrl_port):
     raise KsftSkipEx("the hosts reject the ntuple rules of the test")
 
 
-def _setup_nic(cfg, udp_port, ctrl_port):
+def _setup_nic(cfg, case, udp_port, ctrl_port):
     """Take the last queue with both an RX and a TX ring out of RSS and steer
     the flows of a case until it ends. Return the queue and the frags per
-    packet that the DUT takes in zero-copy mode."""
+    packet that the DUT takes in the mode of the case."""
     dev = cfg.netnl.dev_get({"ifindex": cfg.ifindex})
-    if "xsk-zerocopy" not in dev["xdp-features"]:
+    if case.mode == "zc" and "xsk-zerocopy" not in dev["xdp-features"]:
         raise KsftSkipEx(f"{cfg.ifname} does not support AF_XDP zero-copy")
 
     req = {"header": {"dev-index": cfg.ifindex}}
@@ -262,7 +275,10 @@ def _setup_nic(cfg, udp_port, ctrl_port):
         raise KsftSkipEx(f"{cfg.ifname} cannot take queue {queue} "
                          "out of RSS") from e
     _steer(cfg, queue, udp_port, ctrl_port)
-    return queue, dev.get("xdp-zc-max-segs", 1)
+    if case.mode == "zc":
+        return queue, dev.get("xdp-zc-max-segs", 1)
+    # An skb takes a descriptor for its linear part and one per frag.
+    return queue, _max_skb_frags() + 1
 
 
 def _next_hop_mac(cfg, addr, peer_mac, ifname, host=None):
@@ -361,7 +377,7 @@ def _test(cfg, case, busy_poll):
         queue, max_frags = 0, _setup_veth(case)
     else:
         timeout, xsk_timeout = NIC_CASE_TIMEOUT, NIC_XSK_TIMEOUT
-        queue, max_frags = _setup_nic(cfg, udp_port, ctrl_port)
+        queue, max_frags = _setup_nic(cfg, case, udp_port, ctrl_port)
 
     if busy_poll:
         # So that SO_PREFER_BUSY_POLL of xskxceiver -b keeps the IRQs masked.
diff --git a/tools/testing/selftests/net/lib/xsk/test_xsk.h b/tools/testing/selftests/net/lib/xsk/test_xsk.h
index dabd2abab31b..e22149762738 100644
--- a/tools/testing/selftests/net/lib/xsk/test_xsk.h
+++ b/tools/testing/selftests/net/lib/xsk/test_xsk.h
@@ -333,7 +333,9 @@ int worker_testapp_validate_tx(struct test_spec *test);
  * lists after the name. A hardware run gives that role to its zero-copy
  * endpoint. It does not do the generic tests: BIDIRECTIONAL swaps the
  * directions, which a hardware run tests one at a time, and the others
- * skip in zero-copy mode.
+ * skip in zero-copy mode. A group with hw_tx_skb also lists tx-skb, for
+ * which a hardware run also gives the TX role to a copy-mode endpoint, as
+ * copy mode hands USO to the device too.
  */
 static const struct test_spec hw_rx_tx_tests[] = {
 	{.name = "SEND_RECEIVE", .test_func = testapp_send_receive},
@@ -391,6 +393,7 @@ static const struct test_group {
 	u32 nb_tests;
 	bool hw_rx;
 	bool hw_tx;
+	bool hw_tx_skb;
 } test_groups[] = {
 	{hw_rx_tx_tests, ARRAY_SIZE(hw_rx_tx_tests), true, true},
 	{hw_rx_tests, ARRAY_SIZE(hw_rx_tests), true, false},
diff --git a/tools/testing/selftests/net/lib/xsk/xskxceiver.c b/tools/testing/selftests/net/lib/xsk/xskxceiver.c
index bc92de5e8323..131c10e3e2dd 100644
--- a/tools/testing/selftests/net/lib/xsk/xskxceiver.c
+++ b/tools/testing/selftests/net/lib/xsk/xskxceiver.c
@@ -227,8 +227,9 @@ static void print_tests(void)
 	for (i = 0; i < ARRAY_SIZE(test_groups); i++) {
 		group = &test_groups[i];
 		for (j = 0; j < group->nb_tests; j++, id++)
-			printf("%u: %s%s%s\n", id, group->tests[j].name,
-			       group->hw_rx ? " rx" : "", group->hw_tx ? " tx" : "");
+			printf("%u: %s%s%s%s\n", id, group->tests[j].name,
+			       group->hw_rx ? " rx" : "", group->hw_tx ? " tx" : "",
+			       group->hw_tx_skb ? " tx-skb" : "");
 	}
 }
 
-- 
2.38.1

