Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 433CE606A32D
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 22:53:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=O6w9+1Ng;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XS739QpJ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 1DAD9616CB;
	Thu,  3 Dec 2026 22:53:34 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id EUFEAAfZt5dX; Thu,  3 Dec 2026 22:53:33 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0BB6161B32
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796338413;
	b=RVBna7jp33VVxAkazUHkjwglP1nGhPqPjIOabrHdrMESXl/C6lhOq1R/aHIgEvFjfpVB
	 D1ciaHZxtomR7Wv2mlkv+cYMv5v5qG6lRPlDicwnxKOCUhayrb3SR2nQQUiF3764jk96H
	 nV3NCrSSMFLLdySMbuiJFs+wsctpr4E9GcLBYDfF4cLMEjnagH6vG6vV4l5sbPpFeT1sL
	 gUNrduVYpSXyVuqP1HZ3DK7v7+FUiBsYDPPOyO2N+aIcJBvte8JjsaHw7NHJm/vvjmMVg
	 xNWkcUZOTkvm0LhPHTqNczHVqdxZq+r3Tj6vZM2PsOyCwzDtqqsklvTpTRxKyoco+UQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796338413;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Content-Transfer-Encoding:X-BeenThere:
	 X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=o2FMrr0ZpvJR7K7rvArOB4pTDwoeQS5z3KpPbkon+Ag=;
	b=fs4qqvDYB3Y34yfnRwBnI6dj7rVJgzSPXZnoInKrrpoOV8DXNMz+x5IqrmCAuKEb4ViK
	 DFlTAvWkb8vD8w5Lu845yzhPVqaZUy/5Dy8ZVbny+58IuQFcx3D6qjJmGCwVoLQzLjswG
	 IzbhPE/VsjAW3BrwdmELCb89fRc3efRLw5gXFvtjG7acOUtCN5glW6FiqRbOBxWD6vI4l
	 bOSNoifFW14bSzgLpiJvlFGMDC1kyiFsi1Y+rrBefXibzJsPABwo7zv5h6TMyF9W9ASqo
	 wBzZYLrJgyNH6Ab4JRw3l0PqgvPuqslakHts1uF+l7xeijWlIoiai3o6qw+graQZEaw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=XS739QpJ;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796338413;
	bh=o2FMrr0ZpvJR7K7rvArOB4pTDwoeQS5z3KpPbkon+Ag=;
	h=From:Date:Subject:To:Cc:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:Reply-To:From;
	b=O6w9+1NgHpAc321u/n18EGQnlTW3ujM0KvThZ5qNMNMiuhf45zwubzxzTVXC7bJt6
	 vmUxQ+GYtwQ/DljWvZBYIaJeSVS6J0jkmXvnAaPp7qbpR98NWAyiP70YYDP0XEAbIP
	 qzkem5tlfKvQ1kj5OPxc+oyVwrtI5m+CEvPSnjBUZO5qLQKIqcAbIBQ0hfylqNdNfj
	 FGnUkMEaB/5tqcWaIFV/95OIcrNA4sz7e3Zmnvn1Gh82/AlNBjQgIx0W57waScyb8N
	 HoQ3UvITldt3ECo72Z2PJ1HMNzmqqCfDkv6yRaxq2ONJTwGIPvA1WbGo1sJTTMyBRh
	 mXYODWAH7AOBA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0BB6161B32;
	Thu,  3 Dec 2026 22:53:33 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 125B4932
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 22:53:32 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EC1EE61B32
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 22:53:31 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id QeAk5nxxWOlY for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 22:53:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org A1B68616CB
Authentication-Results: smtp3.osuosl.org; arc=pass header.oldest-pass=0
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=devnull+matt.boondocker.io@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=XS739QpJ
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id A1B68616CB
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 22:53:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 38A1C605C5;
 Thu,  3 Dec 2026 22:53:28 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id AF2BD1F0092B;
 Thu,  3 Dec 2026 22:53:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796338407;
 bh=o2FMrr0ZpvJR7K7rvArOB4pTDwoeQS5z3KpPbkon+Ag=;
 h=From:Date:Subject:To:Cc:Reply-To;
 b=XS739QpJbHs4gtsOHRV7fnqTdTSOdB5tM/6mrVOwA4COsxA5JbM4t7AEIlKzIGGfR
 vJj4vx6B8Ik3UVJbvPAEX+tYOyHWq2i3W5IZqGnNmy8uGzuVdxHMSl83NrRmdlBvq7
 v1cINDx4EsQRYWt7BHgOboYjH5cPAbZjRZ6jjFsZRibxHuvB5APSjd2YCpA0cqPM69
 KSlsc5+V3u6GW6AXEvcOYYtf36gVTpTv7KGreuc1FWAyO0mgGHjXYONZYxPS09RmwX
 +ZTErLkIo33tRW0bH2dNTbuY8S+zBctUdY9DqKREZpfIGexDUOHziDxtSOkzkOnywo
 3pHwSLVPXXW4Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 09C8F4FB4B;
 Thu,  3 Dec 2026 22:53:26 +0000 (UTC)
From: Matt Thompson via B4 Relay <devnull+matt.boondocker.io@kernel.org>
Date: Thu, 03 Dec 2026 15:53:13 -0700
Subject: [PATCH net v2] i40e: stop XSK queue pairs in VSI shutdown order
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261203-b4-i40e-xsk-queue-order-v2-1-e14b712d5fc2@boondocker.io>
X-B4-Tracking: v=1; b=H4sIANjyEWsC/4WNwQ6CMBBEf4Xs2TVtQUg8+R+GAy2LrCRdbYFgC
 P9uwQ/wMslM3sysECkwRbhmKwSaObL4ZMwpA9c3/kHIbfJglCl1ErQFcqEIlzjge6KJUEJLAZV
 WuTK5UVVjILVfgTpejuU7eBqh/oVxsk9y4765Yz3HUcLn+J/1Af+9mjVqrPLKdfbSKF2UNyviW
 3EDhTML1Nu2fQH1GWr92QAAAA==
X-Change-ID: 20261202-b4-i40e-xsk-queue-order-0103023207a2
To: Tony Nguyen <anthony.l.nguyen@intel.com>, 
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, 
 Andrew Lunn <andrew+netdev@lunn.ch>, 
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>, 
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Jesper Dangaard Brouer <hawk@kernel.org>, 
 John Fastabend <john.fastabend@gmail.com>, 
 Stanislav Fomichev <sdf@fomichev.me>
Cc: intel-wired-lan@lists.osuosl.org, netdev@vger.kernel.org, 
 bpf@vger.kernel.org, stable@vger.kernel.org, 
 Matt Thompson <matt@boondocker.io>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796338404; l=9148;
 i=matt@boondocker.io; s=i40e-20261202; h=from:subject:message-id;
 bh=Kw+/QoClE4bHU6sxwMHlGgxkmotvUFCpP7uSDzXIpN8=;
 b=JMY3icTkYRjuI/ul2A6px6E2oxpaQEQvLeWvQo2lqBHsXnJd2h6DzOvwROBwtLqNYZxQXaZpX
 79Sd/EotFELDOWrcbSMFLUSTTpL5/enI+dF8zjAKY/RkeMXq689sniX
X-Developer-Key: i=matt@boondocker.io; a=ed25519;
 pk=l4B2XzLnJy69e+DD6+nU7pT3mKYQM4G28KIhAt5IOyA=
X-Endpoint-Received: by B4 Relay for matt@boondocker.io/i40e-20261202 with
 auth_id=1723
X-Original-From: Matt Thompson <matt@boondocker.io>
Content-Transfer-Encoding: 7bit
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
Reply-To: matt@boondocker.io
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Matt Thompson <matt@boondocker.io>

An AF_XDP zero-copy pool transition on an active X710 can time out
disabling the regular Tx ring. With 12 combined queues and simultaneous
2048-frame bursts on queues 0 and 11, the original driver reported
"VSI seid 390 Tx ring 11 disable timeout" and networking stopped
responding.

The queue-pair path disables Tx before Rx. The whole-VSI shutdown path
first announces the Tx disable to firmware, disables Rx, waits for the
Rx disable erratum, and then disables both regular and XDP Tx queues.
Use that sequence for a single queue pair as well. Bring Rx up before
Tx on enable, matching the whole-VSI start path.

The Tx queue disable request is asynchronous. The X710 leaves QENA_STAT
set until a disable marker has traversed the Tx pipe, including when
the descriptor ring is empty. The original ten 10-20 us sleeps can
report failure while QENA_REQ is clear and QENA_STAT is still set; in
the test the status then cleared within milliseconds. Poll the status
with an elapsed-time deadline before cleaning the rings and releasing
the AF_XDP pool. The deadline covers the observed multi-millisecond
transitions without using a fixed retry count.

With this change, 1,000 AF_XDP setup/teardown cycles at 12 queues
completed 2,048 Tx descriptors per cycle on each of queues 0 and 11.
Another 310 cycles closed the sockets with 2,048 Tx descriptors per
queue still uncompleted. Neither test produced a disable timeout or
AF_XDP teardown warning.

Fixes: 123cecd427b6 ("i40e: added queue pair disable/enable functions")
Cc: stable@vger.kernel.org
Signed-off-by: Matt Thompson <matt@boondocker.io>
---
Changes in v2:
- Share the per-queue disable wait with the full-VSI path, as requested by Maciej Fijalkowski.
- Order the new local declarations in reverse Christmas tree style.
- Wait for Tx QENA_STAT with a time-based deadline so the hardware disable marker can drain before AF_XDP buffers are released.
- Retain the v1 queue shutdown and startup ordering changes.
- Link to v1: https://patch.msgid.link/20261202-b4-i40e-xsk-queue-order-v1-1-737cfb5a0146@boondocker.io

To: Tony Nguyen <anthony.l.nguyen@intel.com>
To: Przemek Kitszel <przemyslaw.kitszel@intel.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>
To: "David S. Miller" <davem@davemloft.net>
To: Eric Dumazet <edumazet@kernel.org>
To: Jakub Kicinski <kuba@kernel.org>
To: Paolo Abeni <pabeni@redhat.com>
To: Alexei Starovoitov <ast@kernel.org>
To: Daniel Borkmann <daniel@iogearbox.net>
To: Jesper Dangaard Brouer <hawk@kernel.org>
To: John Fastabend <john.fastabend@gmail.com>
To: Stanislav Fomichev <sdf@fomichev.me>
Cc: intel-wired-lan@lists.osuosl.org
Cc: netdev@vger.kernel.org
Cc: bpf@vger.kernel.org
---
 drivers/net/ethernet/intel/i40e/i40e_main.c | 148 ++++++++++++++--------------
 1 file changed, 72 insertions(+), 76 deletions(-)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_main.c b/drivers/net/ethernet/intel/i40e/i40e_main.c
index abbc71e81..555eac07e 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_main.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_main.c
@@ -7,6 +7,7 @@
 #include <linux/net/intel/libie/rx.h>
 #include <linux/if_bridge.h>
 #include <linux/if_macvlan.h>
+#include <linux/iopoll.h>
 #include <linux/module.h>
 #include <net/pkt_cls.h>
 #include <net/xdp_sock_drv.h>
@@ -4660,6 +4661,8 @@ static void i40e_netpoll(struct net_device *netdev)
 #endif
 
 #define I40E_QTX_ENA_WAIT_COUNT 50
+#define I40E_TXQ_ENABLE_TIMEOUT_US 1000
+#define I40E_TXQ_DISABLE_TIMEOUT_US 20000
 
 /**
  * i40e_pf_txq_wait - Wait for a PF's Tx queue to be enabled or disabled
@@ -4674,20 +4677,16 @@ static void i40e_netpoll(struct net_device *netdev)
  **/
 static int i40e_pf_txq_wait(struct i40e_pf *pf, int pf_q, bool enable)
 {
-	int i;
 	u32 tx_reg;
 
-	for (i = 0; i < I40E_QUEUE_WAIT_RETRY_LIMIT; i++) {
-		tx_reg = rd32(&pf->hw, I40E_QTX_ENA(pf_q));
-		if (enable == !!(tx_reg & I40E_QTX_ENA_QENA_STAT_MASK))
-			break;
-
-		usleep_range(10, 20);
-	}
-	if (i >= I40E_QUEUE_WAIT_RETRY_LIMIT)
-		return -ETIMEDOUT;
-
-	return 0;
+	/* QENA_STAT stays set until the disable marker leaves the Tx pipe.
+	 * The pipe can take milliseconds to drain even when the ring is empty.
+	 */
+	return read_poll_timeout(rd32, tx_reg,
+				 enable == !!(tx_reg & I40E_QTX_ENA_QENA_STAT_MASK),
+				 200, enable ? I40E_TXQ_ENABLE_TIMEOUT_US :
+				 I40E_TXQ_DISABLE_TIMEOUT_US, false, &pf->hw,
+				 I40E_QTX_ENA(pf_q));
 }
 
 /**
@@ -5293,6 +5292,39 @@ static void i40e_pf_unquiesce_all_vsi(struct i40e_pf *pf)
 		i40e_unquiesce_vsi(vsi);
 }
 
+static int i40e_queue_pair_wait_queues_disabled(struct i40e_vsi *vsi, int pf_q)
+{
+	struct i40e_pf *pf = vsi->back;
+	int ret;
+
+	ret = i40e_pf_txq_wait(pf, pf_q, false);
+	if (ret) {
+		dev_info(&pf->pdev->dev,
+			 "VSI seid %d Tx ring %d disable timeout\n",
+			 vsi->seid, pf_q);
+		return ret;
+	}
+
+	if (i40e_enabled_xdp_vsi(vsi)) {
+		int xdp_q = pf_q + vsi->alloc_queue_pairs;
+
+		ret = i40e_pf_txq_wait(pf, xdp_q, false);
+		if (ret) {
+			dev_info(&pf->pdev->dev,
+				 "VSI seid %d XDP Tx ring %d disable timeout\n",
+				 vsi->seid, xdp_q);
+			return ret;
+		}
+	}
+
+	ret = i40e_pf_rxq_wait(pf, pf_q, false);
+	if (ret)
+		dev_info(&pf->pdev->dev,
+			 "VSI seid %d Rx ring %d disable timeout\n",
+			 vsi->seid, pf_q);
+	return ret;
+}
+
 /**
  * i40e_vsi_wait_queues_disabled - Wait for VSI's queues to be disabled
  * @vsi: the VSI being configured
@@ -5301,41 +5333,13 @@ static void i40e_pf_unquiesce_all_vsi(struct i40e_pf *pf)
  **/
 int i40e_vsi_wait_queues_disabled(struct i40e_vsi *vsi)
 {
-	struct i40e_pf *pf = vsi->back;
 	int i, pf_q, ret;
 
 	pf_q = vsi->base_queue;
 	for (i = 0; i < vsi->num_queue_pairs; i++, pf_q++) {
-		/* Check and wait for the Tx queue */
-		ret = i40e_pf_txq_wait(pf, pf_q, false);
-		if (ret) {
-			dev_info(&pf->pdev->dev,
-				 "VSI seid %d Tx ring %d disable timeout\n",
-				 vsi->seid, pf_q);
-			return ret;
-		}
-
-		if (!i40e_enabled_xdp_vsi(vsi))
-			goto wait_rx;
-
-		/* Check and wait for the XDP Tx queue */
-		ret = i40e_pf_txq_wait(pf, pf_q + vsi->alloc_queue_pairs,
-				       false);
-		if (ret) {
-			dev_info(&pf->pdev->dev,
-				 "VSI seid %d XDP Tx ring %d disable timeout\n",
-				 vsi->seid, pf_q);
-			return ret;
-		}
-wait_rx:
-		/* Check and wait for the Rx queue */
-		ret = i40e_pf_rxq_wait(pf, pf_q, false);
-		if (ret) {
-			dev_info(&pf->pdev->dev,
-				 "VSI seid %d Rx ring %d disable timeout\n",
-				 vsi->seid, pf_q);
+		ret = i40e_queue_pair_wait_queues_disabled(vsi, pf_q);
+		if (ret)
 			return ret;
-		}
 	}
 
 	return 0;
@@ -13408,46 +13412,38 @@ static int i40e_queue_pair_toggle_rings(struct i40e_vsi *vsi, int queue_pair,
 					bool enable)
 {
 	struct i40e_pf *pf = vsi->back;
-	int pf_q, ret = 0;
+	int xdp_q, pf_q, ret;
+	bool has_xdp;
 
+	has_xdp = i40e_enabled_xdp_vsi(vsi);
 	pf_q = vsi->base_queue + queue_pair;
-	ret = i40e_control_wait_tx_q(vsi->seid, pf, pf_q,
-				     false /*is xdp*/, enable);
-	if (ret) {
-		dev_info(&pf->pdev->dev,
-			 "VSI seid %d Tx ring %d %sable timeout\n",
-			 vsi->seid, pf_q, (enable ? "en" : "dis"));
-		return ret;
-	}
+	xdp_q = pf_q + vsi->alloc_queue_pairs;
 
-	i40e_control_rx_q(pf, pf_q, enable);
-	ret = i40e_pf_rxq_wait(pf, pf_q, enable);
-	if (ret) {
-		dev_info(&pf->pdev->dev,
-			 "VSI seid %d Rx ring %d %sable timeout\n",
-			 vsi->seid, pf_q, (enable ? "en" : "dis"));
-		return ret;
-	}
-
-	/* Due to HW errata, on Rx disable only, the register can
-	 * indicate done before it really is. Needs 50ms to be sure
-	 */
-	if (!enable)
-		mdelay(50);
-
-	if (!i40e_enabled_xdp_vsi(vsi))
-		return ret;
+	if (!enable) {
+		/* Use the same firmware transition as i40e_vsi_stop_rings().
+		 * Both TX queues must be announced before RX is stopped.
+		 */
+		i40e_pre_tx_queue_cfg(&pf->hw, pf_q, false);
+		if (has_xdp)
+			i40e_pre_tx_queue_cfg(&pf->hw, xdp_q, false);
+		i40e_control_rx_q(pf, pf_q, false);
+		msleep(I40E_DISABLE_TX_GAP_MSEC);
+		wr32(&pf->hw, I40E_QTX_ENA(pf_q), 0);
+		if (has_xdp)
+			wr32(&pf->hw, I40E_QTX_ENA(xdp_q), 0);
 
-	ret = i40e_control_wait_tx_q(vsi->seid, pf,
-				     pf_q + vsi->alloc_queue_pairs,
-				     true /*is xdp*/, enable);
-	if (ret) {
-		dev_info(&pf->pdev->dev,
-			 "VSI seid %d XDP Tx ring %d %sable timeout\n",
-			 vsi->seid, pf_q, (enable ? "en" : "dis"));
+		return i40e_queue_pair_wait_queues_disabled(vsi, pf_q);
 	}
 
-	return ret;
+	/* The whole-VSI enable path brings RX up before TX. */
+	i40e_control_rx_q(pf, pf_q, true);
+	ret = i40e_pf_rxq_wait(pf, pf_q, true);
+	if (ret)
+		return ret;
+	ret = i40e_control_wait_tx_q(vsi->seid, pf, pf_q, false, true);
+	if (ret || !has_xdp)
+		return ret;
+	return i40e_control_wait_tx_q(vsi->seid, pf, xdp_q, true, true);
 }
 
 /**

---
base-commit: c1c39137dcc3134010566ff29a81c93124efa539
change-id: 20261202-b4-i40e-xsk-queue-order-0103023207a2

Best regards,
--  
Matt Thompson <matt@boondocker.io>


