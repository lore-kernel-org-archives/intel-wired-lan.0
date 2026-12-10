Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACBC1606A31D
	for <intel-wired-lan@archiver.kernel.org>; Thu, 10 Dec 2026 07:52:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=dG5tUDym;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IH0s/kVy
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8A02A40B8E;
	Thu, 10 Dec 2026 07:52:49 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id XOBz6GazXU0G; Thu, 10 Dec 2026 07:52:49 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org DE61C40B91
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796889169;
	b=a8qyOlrk0Fzc0KnEUuWQXLN1la2a+vBb/urdugGjRYLfhirtf41loMrXDxtAOWOEwhrt
	 HwlWBVQHOP4IMkDi8qUn+Ox0LenJlRQx6dYQbPt77xjqgzQJSH9IVE31GlI8nvtGNLI9F
	 dLJTey3UmvhaFN93bdB8+LJLxL6lcm7WFgJuJSz8+8+ZVgQKeanPBXA6Zy1j8BGEuy2gs
	 aVjVayQGXFzr+D/t4Cf5qtcocVEyFoDFRafshSpHP4+IkLzGGgL/QBGh/1nw74aPfXSxS
	 lZAqqkcl+S4Fbxlvi6IGuTOQrD5UHkxjvHeSS4PtSUlAVPmkT3FyszMSfNRfeaZbyBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796889169;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=V+R5qiM5PDuF4spVmC7zbQJl5oj38FmgihXhE2YZbXE=;
	b=o/mMgMZUH/8NUwc8dXcTxtwp8/z5mwVInCcwCDXp9G5UjkxgJooaJBnNpRzxXcefnL26
	 dPPH207H1RP4V3x11rIrrsHhOKjrwQeJbN+wArnPk/Jle7v0dqejPWY+Inf4lCkHd0wS+
	 3Rr1V7oUZ4LNv+cjozbY+PIujb2IHJ0D38DPv6+vfOqukCSWgB8B5usZFwWYC6Zmfkg1N
	 hoKJjxLKwziVO0qAEnQKiXCUFdwJ2Vu0pHEc0BNRCuMhe2XimGd6qtvgbsqcdk6hvJUKw
	 q3Hgir9JfExyHM44hGN9G0okoYOTw8ei7z/+nowsoJcYMpn3C7Dbvw7tvox4Zm1ak9g==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="IH0s/kVy";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796889168;
	bh=V+R5qiM5PDuF4spVmC7zbQJl5oj38FmgihXhE2YZbXE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=dG5tUDym0bO0dCrx6Q5O+gToI0zx6zOsTtdOMdgyoXkz7YbU5tDy0g5aUobZPkURM
	 fRvflGRf85d+/jCO7dgt3tSU632w5//vihtzXMDJagNTWm33xCb47PuztR5uIkfyHR
	 mbsitlRfTsaukIpivaXcrpqZI1XjU+l2Fvn9eQclqiTFYNxbNR3/JFRA4taNO8QgJ9
	 tQHB2AFrA4leqfeF9JXPl5JP1OOBRW/uJ4VXkMKVCw34PqKyObYqeAPIBzq/TTjWKC
	 e9SIC70Zm+p8aXyvsHL/Kl8jEz5XiWTI5yr7ehk4SBX7pInN7vJF1qJyCaAvnF06D/
	 rPuf9OeMLXzvg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id DE61C40B91;
	Thu, 10 Dec 2026 07:52:48 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id B348F1BF
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 07:52:47 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 99A2640B8F
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 07:52:47 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id g6qg5Ccoh2OD for <intel-wired-lan@lists.osuosl.org>;
 Thu, 10 Dec 2026 07:52:47 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D190E40B8E
Authentication-Results: smtp4.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=bjorn@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=IH0s/kVy
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D190E40B8E
 for <intel-wired-lan@lists.osuosl.org>; Thu, 10 Dec 2026 07:52:46 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 2E08943087;
 Thu, 10 Dec 2026 07:52:46 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 67D6D1F0092B;
 Thu, 10 Dec 2026 07:52:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796889166;
 bh=V+R5qiM5PDuF4spVmC7zbQJl5oj38FmgihXhE2YZbXE=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=IH0s/kVyRvOPSxkvId2I54w2ST5WGhmGE1XYCG5HTNEjUyr+Ge/etpXOP+i6spoDA
 /YUz37UFedf8SGtUhsrWTOUGQEo4N0KCQ15Wf3Wh3/biYlXj8bmA2ZGe7wNcc60SK9
 0A+pyOEPyVNlmL6TMWIBP31CEwXSPyv11MBa9KEfP8Ge3530BxnPIXsoDh+dGkowdR
 Oj2rdE2sXn7nGfV/FFBF362bXUTsrDhkbdXU0oosao8PKMrSphKrrkIDAkBZyl6YpN
 jUjSoRVe1ywYLqxEs0TNvpxou24qsOQdEyYmE3LXIffwv4FplxWx9afLzF5xateaor
 PW82xZy376dqQ==
From: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>
To: Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Alexei Starovoitov <ast@kernel.org>,
 Daniel Borkmann <daniel@iogearbox.net>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 John Fastabend <john.fastabend@gmail.com>,
 Andrii Nakryiko <andrii@kernel.org>, Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>, netdev@vger.kernel.org,
 bpf@vger.kernel.org
Cc: =?UTF-8?q?Bj=C3=B6rn=20T=C3=B6pel?= <bjorn@kernel.org>,
 Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>, intel-wired-lan@lists.osuosl.org,
 =?UTF-8?q?Cl=C3=A9ment=20Lecigne?= <clecigne@google.com>,
 Michal Swiatkowski <michal.swiatkowski@linux.intel.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 Kurt Kanzenbach <kurt@linutronix.de>,
 Michal Kubiak <michal.kubiak@intel.com>,
 Dragos Tatulea <dtatulea@nvidia.com>,
 Jason Xing <kerneljasonxing@gmail.com>
Subject: [PATCH net v7 1/4] libeth: xsk: Count each XDP_TX buffer on its own
Date: Thu, 10 Dec 2026 08:52:23 +0100
Message-ID: <20261210075229.2611142-2-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261210075229.2611142-1-bjorn@kernel.org>
References: <20261210075229.2611142-1-bjorn@kernel.org>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

libeth counts the completed buffers of an XSk XDP_TX frame from its
shared info, which it reads at the bulk flush, not when it queues the
frame. A zero-copy buffer keeps its shared info in the UMEM, which
userspace may write at any time. Once the last patch of this series
moves it into the buffer pool, the next multi-buffer frame of the poll
can overwrite it first.

It also goes wrong without userspace. When the XDPSQ fills up inside a
multi-buffer frame, libeth sends the first buffers, drops the rest, and
still reports the whole frame.

Make libeth count each buffer on its own SQE, and the packet on the
head. A partly sent frame now counts the bytes of the buffers sent.
Stats stay the same for frames sent in full. It does not fix the
in-flight XDP_TX count that idpf keeps on its XSk queues.

Found by an AI agent while reviewing this code. Not triggered at
runtime.

Fixes: b3ad8450b4dc ("libeth: xsk: add XSk XDP_TX sending helpers")
Acked-by: Alexander Lobakin <aleksander.lobakin@intel.com>
Reviewed-by: Jason Xing <kerneljasonxing@gmail.com>
Signed-off-by: Björn Töpel <bjorn@kernel.org>
---
 include/net/libeth/tx.h  | 8 +++++---
 include/net/libeth/xdp.h | 9 ++++++++-
 include/net/libeth/xsk.h | 6 ++++--
 3 files changed, 17 insertions(+), 6 deletions(-)

diff --git a/include/net/libeth/tx.h b/include/net/libeth/tx.h
index c3db5c6f1641..a8cf03c8be71 100644
--- a/include/net/libeth/tx.h
+++ b/include/net/libeth/tx.h
@@ -22,7 +22,8 @@
  * @LIBETH_SQE_XDP_XMIT: &xdp_frame, unmap and xdp_return_frame_bulk(), stats
  * @LIBETH_SQE_XDP_XMIT_FRAG: &xdp_frame frag, only unmap DMA
  * @LIBETH_SQE_XSK_TX: &libeth_xdp_buff on XSk queue, xsk_buff_free(), stats
- * @LIBETH_SQE_XSK_TX_FRAG: &libeth_xdp_buff frag on XSk queue, xsk_buff_free()
+ * @LIBETH_SQE_XSK_TX_FRAG: &libeth_xdp_buff frag on XSk queue, xsk_buff_free(),
+ *			    stats
  */
 enum libeth_sqe_type {
 	LIBETH_SQE_EMPTY		= 0U,
@@ -50,9 +51,10 @@ enum libeth_sqe_type {
  * @xsk: XSk Rx frame from XDP_TX action
  * @dma: DMA address to unmap
  * @len: length of the mapped region to unmap
- * @nr_frags: number of frags in the frame this buffer belongs to
+ * @nr_frags: number of frags in the frame this buffer belongs to, not for XSk
  * @packets: number of physical packets sent for this frame
- * @bytes: number of physical bytes sent for this frame
+ * @bytes: number of physical bytes sent for this frame, or for this buffer
+ *	   on XSk
  * @priv: driver-private scratchpad
  */
 struct libeth_sqe {
diff --git a/include/net/libeth/xdp.h b/include/net/libeth/xdp.h
index 898723ab62e8..66a3c4ec9967 100644
--- a/include/net/libeth/xdp.h
+++ b/include/net/libeth/xdp.h
@@ -1794,12 +1794,19 @@ __libeth_xdp_complete_tx(struct libeth_sqe *sqe, struct libeth_cq_pp *cp,
 	switch (type) {
 	case LIBETH_SQE_XDP_TX:
 	case LIBETH_SQE_XDP_XMIT:
-	case LIBETH_SQE_XSK_TX:
 		cp->xdp_tx -= sqe->nr_frags;
 
 		cp->xss->packets++;
 		cp->xss->bytes += sqe->bytes;
 		break;
+	case LIBETH_SQE_XSK_TX:
+		cp->xss->packets++;
+		fallthrough;
+	case LIBETH_SQE_XSK_TX_FRAG:
+		/* One buffer per SQE, see libeth_xsk_tx_fill_buf() */
+		cp->xdp_tx--;
+		cp->xss->bytes += sqe->bytes;
+		break;
 	default:
 		break;
 	}
diff --git a/include/net/libeth/xsk.h b/include/net/libeth/xsk.h
index 249b1c740788..2cd4252a3445 100644
--- a/include/net/libeth/xsk.h
+++ b/include/net/libeth/xsk.h
@@ -129,6 +129,10 @@ libeth_xsk_tx_fill_buf(struct libeth_xdp_tx_frame frm, u32 i,
 
 	sqe = &sq->sqes[i];
 	sqe->xsk = xdp;
+	/* Count each buffer on its own SQE. The shared info of the frame
+	 * may change before the bulk is flushed.
+	 */
+	sqe->bytes = desc.len;
 
 	if (!(desc.flags & LIBETH_XDP_TX_FIRST)) {
 		sqe->type = LIBETH_SQE_XSK_TX_FRAG;
@@ -136,8 +140,6 @@ libeth_xsk_tx_fill_buf(struct libeth_xdp_tx_frame frm, u32 i,
 	}
 
 	sqe->type = LIBETH_SQE_XSK_TX;
-	libeth_xdp_tx_fill_stats(sqe, &desc,
-				 xdp_get_shared_info_from_buff(&xdp->base));
 
 	return desc;
 }
-- 
2.56.1

