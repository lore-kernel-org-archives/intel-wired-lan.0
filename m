Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1083606A32F
	for <intel-wired-lan@archiver.kernel.org>; Sat, 19 Dec 2026 17:28:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=TMKrrNVS;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=SjcjIUQy
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id BEC2881F2C;
	Sat, 19 Dec 2026 17:28:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zk3Ma5qxTI0l; Sat, 19 Dec 2026 17:28:50 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org C887781F2A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797701330;
	b=RAcju3CymCDpUcBl1p2VZLdr9et2/2HmzX7fkaDH6y2TCGUvlMm6CLDXhuHEmgVeD645
	 KyzP5c+DTBvbPIXuaKnj0e6vQS7K+ATyOIWL2HOfqSC1cVeNoLUZz841YzIKT8thHhD7D
	 /eEAdjaWwDcm6DONUD9i71w4Yjutsy0x6BKfP7BzL08tBS1YvvgPx7hRRJzJ7ZROvYGfU
	 Il/CBr/q2lefxhjC7gS5lEXTyYxMeyS5rPmw3fk/L4Pa4ulyOlrmbrcleWG3QTeXknzGh
	 L67iXgEBaJL+4G0yZYHD9T1xTMZOtZ0IfDVR7YdwJm0orX4NIGzPVwazlahO99rps4g==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797701330;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=kN3abhH2iwE+em6WcF1ADekQvj6OkelmrjquTWdiGMw=;
	b=ASYG5KKwObCy8C/WpX8WLnbZtdi3I6Vyy2XHp8eiNGRpnAk5lNLBLGBhaxlvQD0L570B
	 0TlwPl6DIM7qKbAx5GL1zCbIFVCnLmArGXjzU9L0OeO4XgYa5C2wkRbDwK/EijldgSn+w
	 dqU/1d6NUAaG2PtFfRFu9ZbJiSqOd/cS4ki8uPGouYlbCZLiK6LqUwStvt5rCE6lfvvYm
	 K6ExjBFXpBEj7z1sWYPdpk/amqqrRr2IW512gJ5lioFJE2XdPVrhwacMqFoLXSif0+hLN
	 jfoBGKRC75P1mNG0bExmHwiTEuDy++JHO5h84lvzoTZF9tu9EorqqQU9ZA/qjZ//Qhg==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797701330;
	bh=kN3abhH2iwE+em6WcF1ADekQvj6OkelmrjquTWdiGMw=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=TMKrrNVSK1u7KSnfncmKeEzQu2hi/8C6hfYBU7AD/rInWnyPYcs6SfR+xbF9gv9FL
	 q/F7wCzDmQaONGLOuS0bdFo0GqHTQzl3xNyq50+Dp2izUF7BTBuqRADNHsm8jCmtE9
	 dC8Ke/lVBM9IZI2AgcYdueOz1OwwFAzMvcjNzniQfTIHTU/gk0zBJymfznAO/U0eBN
	 MRtQRVvlrXjm9OEDKzyhZBC1FAOLZiiyLgjcGuFRXPgeNEdANPUS0CiEVweO6UjdJm
	 U6BNTmhkkilWJuyZh12uECjoiRA/7PZM24eIJJ+ASufATQhaHvccJJY7JQHbtp5gT0
	 xh8wwiXr9rlyA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id C887781F2A;
	Sat, 19 Dec 2026 17:28:50 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 376416C
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 17:28:49 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 28EB840063
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 17:28:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id OdM8SwNMVnYy for <intel-wired-lan@lists.osuosl.org>;
 Sat, 19 Dec 2026 17:28:48 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 92B7F400B5
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=170.10.133.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.133.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=mschmidt@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp2.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256
 header.s=mimecast20190719 header.b=SjcjIUQy
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 92B7F400B5
 for <intel-wired-lan@lists.osuosl.org>; Sat, 19 Dec 2026 17:28:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797701324;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=kN3abhH2iwE+em6WcF1ADekQvj6OkelmrjquTWdiGMw=;
 b=SjcjIUQy22W9GfL1HcvY8zDqGxv/C8sRoBjg8sOiSwp94o20IrW161Rcqo30OraFDl6s0R
 9PCVfWEmWomJlusEQTp9pykObCCRlZA0ehuJG2DbfQUdWiy9GQKS5WsU2weorj/TMrvlH7
 sMk+XsqCX3WiPriPS9hj7HgTfih+kWQ=
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-108--pUsHkeGOxi79P6LJ06MfQ-1; Sat,
 19 Dec 2026 17:28:38 +0000
X-MC-Unique: -pUsHkeGOxi79P6LJ06MfQ-1
X-Mimecast-MFC-AGG-ID: -pUsHkeGOxi79P6LJ06MfQ_1797701316
Received: from mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.111])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 5371D195608B; Sat, 19 Dec 2026 17:28:35 +0000 (UTC)
Received: from mschmidt-thinkpadp1gen4i.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-08.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 080D91800BFE; Sat, 19 Dec 2026 17:28:30 +0000 (UTC)
From: Michal Schmidt <mschmidt@redhat.com>
To: intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 tirthendu.sarkar@intel.com, aleksandr.loktionov@intel.com
Subject: [PATCH net v2] i40e: free the armed xdp_buff when cleaning the Rx ring
Date: Sat, 19 Dec 2026 18:28:29 +0100
Message-ID: <20261219172829.153772-1-mschmidt@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.111
X-Mimecast-MFC-PROC-ID: o4m4w90AI4EAzJ9oOKOlAKO_B3_CaCHqQMiEgiJQPSc_1797701316
X-Mimecast-Originator: redhat.com
Content-Transfer-Encoding: 8bit
content-type: text/plain; charset="US-ASCII"; x-default=true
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
X-Spam-Status: No, score=-22.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i40e_clean_rx_irq() legitimately exits mid-packet with the ring's
xdp_buff armed ("if (!size) break"): the remaining descriptors of a
chained frame are processed in the next poll, so an armed
rx_ring->xdp_ctx.xdp across polls is by design.

If the ring is torn down while a packet is pending (ifdown/ifup,
ethtool -G, MTU change, PF reset), the drain in i40e_clean_rx_ring()
drops the pagecnt_bias references of every Rx buffer slot, but the
reference that i40e_get_rx_buffer() lent to the pending packet's
head (and to each registered frag) is not accounted for by the
drain: the head page is left with one leaked reference. Nothing
clears the armed xdp_buff's data pointers either:
xdp_init_buff() at reconfiguration only resets frame_sz/rxq/flags.
The first frame received after the rebuild is therefore misprocessed
as a continuation of the phantom packet: i40e_add_xdp_frag() writes
skb_shared_info state into the stale page and i40e_build_skb()
constructs an skb over it.

i40e_set_ringparam() can also resurrect an armed xdp_buff that
points at freed pages: it clones the live rings into temporary ones
while the interface is still running, so a clone can inherit an
armed xdp_buff. If the pending packet completes between the clone
and i40e_down(), the pages are freed by the time of the copy-back,
and the clone's xdp_buff is copied over the live ring pointing at
them. The first frame received after the rebuild then writes into
freed memory, as reproduced on net/main v7.4-rc6:

    BUG: KASAN: use-after-free in i40e_clean_rx_irq [i40e]
    Write of size 1 at addr ffff8881d6297ec2 by task swapper/8/0
    ...
    kernel BUG at include/linux/mm.h:1189!  /* page_frag_free(),
       VM_BUG_ON_PAGE(page_ref_count(page) == 0), from skb_release_data()
       of an skb built over the same freed page */

The same signature was observed twice in an ethtool feature-toggle
test under traffic, originally reported by the Red Hat QE team on
RHEL 9.8. With an instrumented driver, the armed xdp_buff
surviving i40e_clean_rx_ring() and the misprocessed first frame
afterwards are directly observable within a few ring teardown
cycles under a flood of chained frames. A self-contained
reproducer and the instrumentation are available at
https://gitlab.com/mschmidt2/repro/-/tree/master/RHEL-156006.

The sibling ice driver handles this state in ice_clean_rx_ring() by
returning the armed buffer before draining the ring slots. Do the
same in i40e: xdp_return_buff() drops the reference that
i40e_get_rx_buffer() lent to the pending packet's head and to each
registered frag, so the subsequent __page_frag_cache_drain() of the
same slots returns the pages to the allocator exactly once.
Clearing the cloned xdp_ctx in i40e_set_ringparam() together with
the already cleared xdp_rxq prevents the clone from carrying the
stale state back. With the i40e_clean_rx_ring() change alone, the
allocation-failure unwind path in i40e_set_ringparam() would call
xdp_return_buff() on a clone that may still share pages with the
live ring; the memset prevents this as well.

This bug was found, analyzed, and the fix developed with AI
assistance (GLM 5.3, via the OpenCode agent). The commit message
was revised following review by Claude Opus 5.5, also via OpenCode.
Reproduction and validation were performed on an Intel XL710.

Fixes: e213ced19bef ("i40e: add support for XDP multi-buffer Rx")
Signed-off-by: Michal Schmidt <mschmidt@redhat.com>
---
Changes in v2: also clear the cloned xdp_ctx in i40e_set_ringparam()
and drop the comment above the i40e_clean_rx_ring() hunk (feedback
from Aleksandr Loktionov and the Sashiko AI review); reword the
commit message to accurately describe the page reference accounting;
add AI assistance disclosure.
---
 drivers/net/ethernet/intel/i40e/i40e_ethtool.c | 1 +
 drivers/net/ethernet/intel/i40e/i40e_txrx.c    | 5 +++++
 2 files changed, 6 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
index 58d842d67642..26b009eccb75 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_ethtool.c
@@ -2180,6 +2180,7 @@ static int i40e_set_ringparam(struct net_device *netdev,
 			rx_rings[i].rx_bi = NULL;
 			/* Clear cloned XDP RX-queue info before setup call */
 			memset(&rx_rings[i].xdp_rxq, 0, sizeof(rx_rings[i].xdp_rxq));
+			memset(&rx_rings[i].xdp_ctx, 0, sizeof(rx_rings[i].xdp_ctx));
 			/* this is to allow wr32 to have something to write to
 			 * during early allocation of Rx buffers
 			 */
diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index 7f68adb5109b..98676d22c1b2 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -1470,6 +1470,11 @@ void i40e_clean_rx_ring(struct i40e_ring *rx_ring)
 	if (!rx_ring->rx_bi)
 		return;
 
+	if (rx_ring->xdp_ctx.xdp.data) {
+		xdp_return_buff(&rx_ring->xdp_ctx.xdp);
+		rx_ring->xdp_ctx.xdp.data = NULL;
+	}
+
 	if (xdp_rxq_info_is_reg(&rx_ring->xdp_rxq))
 		xdp_rxq_info_unreg(&rx_ring->xdp_rxq);
 
-- 
2.56.1

