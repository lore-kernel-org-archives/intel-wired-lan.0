Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D0C606A32D
	for <intel-wired-lan@archiver.kernel.org>; Wed,  9 Dec 2026 06:59:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5KgD5U4X;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXXiIAN0
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id C4B41606CF;
	Wed,  9 Dec 2026 06:59:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 4ExvpdWElvX3; Wed,  9 Dec 2026 06:59:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 0F583607DC
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796799564;
	b=IE2FONg8XONdWNp2MGjBG7vDK9bMZSsiJKvsVZuy6aKLpNrjHj6JKJK+vQuLRM1fagNI
	 baSBIZhDLSev2r5ewJIhXSAaIhVO/Q0NTLXgKIPd6USQzlz9XvWr9bLGjGDP7f46xsJ7C
	 jMR/IoX6LqQ9aJ0FsvJK7n/BowPG2aiY0iFnXWeiseunI51famqnYyEPqc/94C1Z2nCAf
	 3JXFCu0732H8dp87sdVsannVwcW95IMIWTSj1ydiN5QMf1pNuV0oMiXa/+mI0gapbrpSz
	 lSRIOnqjoHJwNEPpzxUcP/MC56WiK3a4LsCX9SmqdieBy9fNnspNyYnHvY10etWHsZg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796799564;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:Precedence:
	 List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=IP+yMAUas33SMQuRIzCxrxCPsqszdY5h3Q2tpWSOQnQ=;
	b=jeTPfKYZDqww+fv9dfdBwafjrkSfd5V4DijqFYVa7pz9rl4rARdZz2PMSr8/gelNH6pp
	 2p2K7dPCq+teTpVhvItENkhrCZeFx9z/dho6pEPfumGzIcalhUzUw9rchsYwFzydz63Jh
	 Gucgs/Kv5/ouCSZmcnGJUIdWyFlikOw1Kz04cYuvhd3dBaEvUiYm+AzvESNOBPMRFXFRy
	 nvcdEY7bwIN0ql3hO0Oos7eTv1XwJAk6heWI/uZMxAuk34EzawMCHMpXqzvpxk7Pak/2E
	 868+tVpQwXI6HTX92qwQYpmMz3/ERGBNpi6qE5AV6OYIZNdvtl0OjWgOxkHezRCbL+w==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FXXiIAN0;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796799564;
	bh=IP+yMAUas33SMQuRIzCxrxCPsqszdY5h3Q2tpWSOQnQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=5KgD5U4XmgJJOLqs4fc86NX98ALeFdye4xLWQG6qIIdA8SpouCMnaeEWveLgc3WdG
	 e6vDn98RrE2UREE/ZjMG1n3NaSuujhGSK2gQMgry//NryKoe6/nVHTCzGjAl8DfZz6
	 ZzKyZLfb3fsuo8P6KWlgYTc3K/E6GGbzsues/R8bM0Nupym6iXnUL+TyNq9D7Vr7fG
	 U6yaSdoDkyIejuH5Fy91QfOD6J8sDLVvH7LgqXgCgilerrxFgkPVxHNc+JdVkyxxPK
	 HzUang5kmEl+m6he77UnU1IN4hM35WLN/GP3gWW3l3NcKwPqCHe1SrEaWg2hK/jyfH
	 Y+Kf2DYhC5J/w==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 0F583607DC;
	Wed,  9 Dec 2026 06:59:24 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 12BCC1C6
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:59:23 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id ED508607DC
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:59:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HH4CWXaON06v for <intel-wired-lan@lists.osuosl.org>;
 Wed,  9 Dec 2026 06:59:22 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 3F5CA606CF
Authentication-Results: smtp3.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=FXXiIAN0
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 3F5CA606CF
 for <intel-wired-lan@lists.osuosl.org>; Wed,  9 Dec 2026 06:59:21 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 128A540E33;
 Wed,  9 Dec 2026 06:59:21 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9753B1F0092B;
 Wed,  9 Dec 2026 06:59:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796799560;
 bh=IP+yMAUas33SMQuRIzCxrxCPsqszdY5h3Q2tpWSOQnQ=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=FXXiIAN0JK/aI9TJMXbrAxYUT8vbePIhs3xrEzGeg6TBlou5FeYUZSZBm7WHR7Uu6
 Onm/66wGPu/emfyFncf8wmYnxupN26+F18vb/GIb5hmZKQv5IPbPZFfeCcwo7pHYdV
 uQGGebhRS/53GWintQC4GYDM31lXUimwkk21OPVaDwPhThywTj459hHp0fr5yTz7Z9
 gSrf//g42oxZpbeGOJP2fHyG5o7GrzO+9aXjtwkN/Jy07CNjcfJmPCFsOC7EIOSEl4
 nrU3rMQ/utovdAWS9CDm7lDLqdt85AYvnT6ehNmZ2hvSAhpcTVgMG5VM9G5OJw2eBQ
 gV+EYPlaHT8dQ==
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
 Dragos Tatulea <dtatulea@nvidia.com>
Subject: [PATCH net v6 1/4] libeth: xsk: Count each XDP_TX buffer on its own
Date: Wed,  9 Dec 2026 07:58:59 +0100
Message-ID: <20261209065904.1420738-2-bjorn@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209065904.1420738-1-bjorn@kernel.org>
References: <20261209065904.1420738-1-bjorn@kernel.org>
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
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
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

