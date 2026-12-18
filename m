Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81A08606A31D
	for <intel-wired-lan@archiver.kernel.org>; Fri, 18 Dec 2026 00:14:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=xA+klbt/;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c5AWRyh3
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 56A9B40C72;
	Fri, 18 Dec 2026 00:14:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RTuQo3YgdgAb; Fri, 18 Dec 2026 00:14:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1234140C4A
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797552849;
	b=nmF2+ohn735iTePCh711qKuIMkeo4RxyJyB0dTVruSd1Ry/OMQJV+tah/5Kiud9VHmvL
	 LY25Z+VoP3Vvrf1dOBdYYWdJgXTmyyMj25h9p7vyYTeNDs1aB5kmdQyJSpIvRCKPdo/zD
	 NuwgU8d0apcPq6W7be+zSkq09Vq8R/XkWDOrdiI5swCBFbGsnQ8XYqE4zKEqIuqqIWDDK
	 VvCIP15fIz9lhY3oEZL86LS+WJVauHCyr3ygr53S6cF7ANMx784ahl6f/Yj72f1KIO5yu
	 hBFmAG3TL7kUa+LWOGqK7O6moNe8m6gnyI4Kw8BVgZ1MmTFzw9+3wemhAtNM09yFrRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797552849;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:Received:
	 Received:From:To:Cc:Subject:Date:Message-ID:MIME-Version:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:
	 Content-Transfer-Encoding:content-type:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=Y3ZAG505jzjgdz0YHNyxroAuecWj2vSNJ14LtWXRwJw=;
	b=VpVNu9vawCESjsXQTtyE6aOhLkzP3TdwKQioX+s53YZ8r+cdpVDFE2V2pAk9Dt+nLuUn
	 Iv3nPrQjdSgnprJYLLqmdkJa05ONpQhKZHcQs93zmSrxXdUl4CuGy4eeW68uIiokzhtFl
	 mki0l7hGWBUXb0cmgn+dxA5YAjuers+oR6KepX0BXZOGoCQbFzqaf6nWZCgb37a+ixzZs
	 0Lh5vyoBgueDEMB0MKwh3AQeUl1Iailwn7cXg45x4UBp2WxUCiC3wRPfM4SpgO+OWrElX
	 eylt6QoqWIzgH11uCs/UxtY/Ryz31ZVZgx8Y+NQh4LNBuSkgknYpDkDBKOhjOvi/rfA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=c5AWRyh3;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797552849;
	bh=Y3ZAG505jzjgdz0YHNyxroAuecWj2vSNJ14LtWXRwJw=;
	h=From:To:Cc:Subject:Date:List-Id:List-Unsubscribe:List-Archive:
	 List-Post:List-Help:List-Subscribe:From;
	b=xA+klbt/IaGy4SG6xb0YaklxIZ2jtDwIFd4YTF3m7xA0eM2uX+ZsbBBIiwBvxJ+aS
	 ABaLkBbu9d1p5nAjlUNCFxIH66D4X4vFgkpKaqlGgavbEUmWwmtwPOGjLBFyFiOZ/5
	 dEfu8gyZj8se/+uXWC+/rTmfanLYVnVHsbgZUVyvC3aQr+CkBjx4dbqNBO7tDUu9Qw
	 DYxTcQcuwDuQrTCKhHumLr3SKTCp3IIIo2Fa5t+H+JvTXpKdqgJH7PNUslJMy3A3G1
	 k1m08fIs6w+OAtKzTXr6D/1kOu23xORi5WUy0/Rvh0IkkTfLmynZuIY1OmVKv1Vd8+
	 stFMLtgNhe1lQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1234140C4A;
	Fri, 18 Dec 2026 00:14:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 035F0C6
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 00:14:08 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id E897140C4A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 00:14:07 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TMEER1pY1cjg for <intel-wired-lan@lists.osuosl.org>;
 Fri, 18 Dec 2026 00:14:07 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 5BACE40C44
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=mschmidt@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp4.osuosl.org; dkim=pass (1024-bit key,
 unprotected) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256
 header.s=mimecast20190719 header.b=c5AWRyh3
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 5BACE40C44
 for <intel-wired-lan@lists.osuosl.org>; Fri, 18 Dec 2026 00:14:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797552844;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding;
 bh=Y3ZAG505jzjgdz0YHNyxroAuecWj2vSNJ14LtWXRwJw=;
 b=c5AWRyh3MN73VrH31rBSBrj7g3JyMc/KlCtqC2o24SCG0KByegb0BwQfoo6A4dpuzH0ZxB
 6SoQdkFw91jOvcmMgwq0Kx5T0loTqFLknrVaTFFXvpoLF+usCPuz60xqJ/zhS2hiiBvKre
 yd7i1auYuOcuCJ/92iu5JE0Wtexfp/o=
Received: from mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-189-m9fsEpbvPTKh1daVIzlOuQ-1; Fri,
 18 Dec 2026 00:13:59 +0000
X-MC-Unique: m9fsEpbvPTKh1daVIzlOuQ-1
X-Mimecast-MFC-AGG-ID: m9fsEpbvPTKh1daVIzlOuQ_1797552837
Received: from mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.17])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 65EA319560AA; Fri, 18 Dec 2026 00:13:56 +0000 (UTC)
Received: from mschmidt-thinkpadp1gen4i.redhat.corp
 (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
 by mx-prod-int-05.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 5E0D51956086; Fri, 18 Dec 2026 00:13:52 +0000 (UTC)
From: Michal Schmidt <mschmidt@redhat.com>
To: intel-wired-lan@lists.osuosl.org,
	netdev@vger.kernel.org
Cc: anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 jacob.e.keller@intel.com, aleksander.lobakin@intel.com,
 maciej.fijalkowski@intel.com, andrew+netdev@lunn.ch, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 tirthendu.sarkar@intel.com
Subject: [PATCH net] i40e: free the armed xdp_buff when cleaning the Rx ring
Date: Fri, 18 Dec 2026 01:13:50 +0100
Message-ID: <20261218001350.424270-1-mschmidt@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Scanned-By: MIMEDefang 3.0 on 10.30.177.17
X-Mimecast-MFC-PROC-ID: bQKBtBcs5JxWUsvaz6OyeGB0c0axlOZWGZpF2JB4OzU_1797552837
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
X-Spam-Status: No, score=-22.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

i40e_clean_rx_irq() legitimately exits mid-packet with the ring's
xdp_buff armed ("if (!size) break"): the remaining descriptors of a
chained frame are processed in the next poll, so an armed
rx_ring->xdp_ctx.xdp across polls is by design.

If the ring is torn down while a packet is pending (ifdown/ifup,
ethtool -G, MTU change, PF reset), i40e_clean_rx_ring() frees every
Rx buffer page - including the first buffer of the pending packet -
but leaves the armed xdp_buff pointing into the freed page.  The
reconfiguration does not clear the pointers either: xdp_init_buff()
only resets frame_sz/rxq/flags.  The first frame received on the
rebuilt ring is therefore misprocessed as a continuation of the
phantom packet: i40e_add_xdp_frag() writes skb_shared_info state
into the freed page and i40e_build_skb() constructs an skb over it,
producing a use-after-free:

    BUG: KASAN: use-after-free in i40e_clean_rx_irq [i40e]
    Write of size 1 at addr ffff8882973816c2 by task swapper/2/0
    ...
    kernel BUG at include/linux/mm.h:1189!  /* page_frag_free(),
       VM_BUG_ON_PAGE(page_ref_count(page) == 0), from skb_release_data()
       of an skb built over the same freed page */

observed with KASAN twice in two runs of an ethtool feature-toggle
test under traffic, and reproduced on current net/main (v7.4-rc6)
with an instrumented driver: the armed xdp_buff surviving
i40e_clean_rx_ring() and the misprocessed first frame afterwards
are directly observable within a few ring teardown cycles under a
flood of chained frames.  A self-contained reproducer and the
instrumentation are available at
https://gitlab.com/mschmidt2/repro/-/tree/master/RHEL-156006.

The sibling ice driver handles this state in ice_clean_rx_ring() by
returning the armed buffer before draining the ring slots.  Do the
same in i40e: xdp_return_buff() consumes the page references the
pending packet holds (the head and the registered frags), so the
subsequent __page_frag_cache_drain() of the same slots returns them
to the allocator exactly once.

Fixes: e213ced19bef ("i40e: add support for XDP multi-buffer Rx")
Signed-off-by: Michal Schmidt <mschmidt@redhat.com>
---
 drivers/net/ethernet/intel/i40e/i40e_txrx.c | 13 +++++++++++++
 1 file changed, 13 insertions(+)

diff --git a/drivers/net/ethernet/intel/i40e/i40e_txrx.c b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
index 7f68adb5109b..0fa7b0ce66a6 100644
--- a/drivers/net/ethernet/intel/i40e/i40e_txrx.c
+++ b/drivers/net/ethernet/intel/i40e/i40e_txrx.c
@@ -1470,6 +1470,19 @@ void i40e_clean_rx_ring(struct i40e_ring *rx_ring)
 	if (!rx_ring->rx_bi)
 		return;
 
+	/* Return the buffer of a multi-buffer packet whose remaining
+	 * descriptors were never processed.  i40e_clean_rx_irq() can exit
+	 * mid-packet ("if (!size) break") and keeps the state across polls
+	 * by design; after this function frees the ring buffers the armed
+	 * xdp_buff would point into freed memory, so drop it first.
+	 * xdp_return_buff() consumes the pending handoff references so the
+	 * slot drain below returns the pages exactly once.
+	 */
+	if (rx_ring->xdp_ctx.xdp.data) {
+		xdp_return_buff(&rx_ring->xdp_ctx.xdp);
+		rx_ring->xdp_ctx.xdp.data = NULL;
+	}
+
 	if (xdp_rxq_info_is_reg(&rx_ring->xdp_rxq))
 		xdp_rxq_info_unreg(&rx_ring->xdp_rxq);
 
-- 
2.56.1

