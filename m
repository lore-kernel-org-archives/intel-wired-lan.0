Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1837F606A320
	for <intel-wired-lan@archiver.kernel.org>; Mon, 30 Nov 2026 11:58:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mMqBtmzX;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gEePQfYQ
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id E4FE8606DB;
	Mon, 30 Nov 2026 11:58:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id N0vUkDP-RwoF; Mon, 30 Nov 2026 11:58:11 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 54F12606E5
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796039891;
	b=exFLPiJyjsC9rO+tpnX4+li5xzTQ6ZW91q1RBnDxLXPplOZsRL6cNXMjR7s4DH7rNkts
	 AGWCg1Zw/z1WIF21+vNxI0HPWSNyKKPvJEk04m1HkhYiy0C2vgs/7QrJw02lFlz3tE3am
	 H7TFfUs5/up1cT4Kdkbo2QdVIDLz3Yf+parJI46PkR1aYUleHcAqfMlaAhmOJcUTjVq1w
	 biwg9zO46t29RrWuid4q2kh1fblbgkj3R/is+clYoKElkya81SyGrIe+xr2bjt5w2f46w
	 suKcHL9tmY3az8osm3+PZ6s5SkSQhFxDuxK29Th5CDBFylsHo6O8Jw1GTpiBTcG8tUw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796039891;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=YOTBarLJXs6OqJiPEFGsJVGvFiGvOf115rh0mcUxoJk=;
	b=d87C8p3fQsbkUX6ZZe4/K7XWVdVeJpZiKFbrEUDJV85P9Vny1/xAFW5lMvxwlxWwY4tr
	 OCVWHGyVpdnBWXmzgGalgrqkxvapD+YhR0xQyDqgPHGJTFef9IBmyTnsLpZURgo51XmG1
	 rgGfjPo9BuuLPw/MBVLEMGZEa7KWI0DI08kZone+XxSKlDjbNLePDUSCE55Gi4bJCwR7C
	 dzitl8Gx6LQNEA31ifnW9XuI4ZcrOIJ1ojXXatMEQHavVAOsXpE0o1HdmFcf4fpJSX0qu
	 ZF8VxMS/V3n5B5Le6rlZOQT+K4tNOhO+dtP3Owlvg95SNLjJAq8WFFAXDGal5ohCtMQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796039891;
	bh=YOTBarLJXs6OqJiPEFGsJVGvFiGvOf115rh0mcUxoJk=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mMqBtmzXu9y6DIUpjp2o9/hy/e2f/PYjZGkU1El9qxO6QUhwx37tbKEf4ZC1nZuwy
	 nI2EkNwR1C2XuOWGlnRCJVJ7MALrXSLBe46Y6z2iG8xKhQfWwkaFztlZaG1AGBuMj4
	 dqA2VWj256xYX4KfUyaDOb6qjmxT0KZ2waOIs/GcO08RM75XgQChHqlVGNFAxTovip
	 CwbQUuH3SKpNuDpOKX9WmLj/6DbJk+tt7nONOA1ZQtDdRHpsZu3V2KTuCAxopSuRsM
	 R0QYeSdR1xsgV2bnv734OJ2KeMjg8ioQjaNOAfA3WovDhNWxXMiwY3h9/uY69vvsIF
	 KIAlEUIHjze9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 54F12606E5;
	Mon, 30 Nov 2026 11:58:11 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id BF80826D
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 11:58:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id A5E3680A53
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 11:58:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id zzyEB6MLUGno for <intel-wired-lan@lists.osuosl.org>;
 Mon, 30 Nov 2026 11:58:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org F238480A4A
Authentication-Results: smtp1.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=bjorn@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=gEePQfYQ
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp1.osuosl.org (Postfix) with ESMTPS id F238480A4A
 for <intel-wired-lan@lists.osuosl.org>; Mon, 30 Nov 2026 11:58:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 4995D40822;
 Mon, 30 Nov 2026 11:58:08 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 52B361F00898;
 Mon, 30 Nov 2026 11:58:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796039888;
 bh=YOTBarLJXs6OqJiPEFGsJVGvFiGvOf115rh0mcUxoJk=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=gEePQfYQKVM9h0jkgj7FK7RL2gRQdp51V9h6HRAV6Atmy3Gw6E7DHSz0rRxvqifR7
 ynWBV8HhrpNCzLPKQN1O8x7v8WDK5BHweQ1P6W/cE4P5SJ1F0LaIETIrONIDoPFuZe
 HZLhRT0aoUXvwu4v60XSLKa1x4YEL8hd2R4x4GyhEaxDTYnfmHEWiZialg3US66ZtU
 gIzCRpl1GIhc+QT8Or8ud1GtUh/QJlsZIvR0/MaBwKrbYqts1EREq1JCHDrVcQsEM1
 ykPXXgu/DtWw9qRYKdK4uzHEkP5E24+B92MUhaSvbyCFBmtnAr+ZAL4GmO6enYr4NB
 y7GKJ5Km6OpqQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, shuah@kernel.org, netdev@vger.kernel.org,
 bpf@vger.kernel.org, horms@kernel.org, sdf@fomichev.me,
 martin.lau@linux.dev, song@kernel.org, yonghong.song@linux.dev,
 jolsa@kernel.org, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 anthony.l.nguyen@intel.com, przemyslaw.kitszel@intel.com,
 larysa.zaremba@intel.com, tushar.vyavahare@intel.com,
 kerneljasonxing@gmail.com, bastien.curutchet@bootlin.com,
 colin.i.king@gmail.com, intel-wired-lan@lists.osuosl.org,
 linux-kselftest@vger.kernel.org
Subject: Re: [PATCH net 1/3] libeth: xsk: Count each XDP_TX buffer on its own
In-Reply-To: <179587888871.3135.18266598324203799547@kernel.org>
References: <20261127142131.3527737-2-bjorn@kernel.org>
 <179587888871.3135.18266598324203799547@kernel.org>
Date: Mon, 30 Nov 2026 12:58:05 +0100
Message-ID: <87cxrm1qgi.fsf@all.your.base.are.belong.to.us>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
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
X-Spam-Status: No, score=-5.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

netdev-bot+sashiko@kernel.org writes:

> [Severity: Low]
> The enum doc is updated here. Should the struct libeth_sqe kernel-doc in
> the same file be updated as well? It still describes per-frame values:

Will fix.

> [Severity: High]
> Does this decrement move the in-flight count the right way once idpf
> applies it?

[...]

> Should libeth accumulate a positive count here (cp->xdp_tx++, and
> cp->xdp_tx +=3D sqe->nr_frags above)? Or should idpf add cp.xdp_tx
> instead of subtracting it?

Correct, but it is older than this patch. Since 26ce8eb0bb7d ("libeth:
xdp: add XDPSQE completion helpers") libeth counts completed buffers
down from zero and idpf subtracts the result, so xdp_tx only grows. This
patch keeps that convention. It is not related to the shared info, so
that's a separate series.

> [Severity: Low]
> This isn't a bug introduced by this patch, but the kernel-doc for
> struct libeth_cq_pp in include/net/libeth/tx.h says:
>
>  * @xdp_tx: number of XDP-not-XSk frames processed
>
> __libeth_xdp_complete_tx() actually counts buffers, and that includes
> XSk XDP_TX buffers. The old code already counted LIBETH_SQE_XSK_TX
> here. Could the wording be fixed while this code is being changed?

Ya, but with the separate fix above.

> [Severity: High]
> This is a pre-existing issue and was not introduced by this patch. It
> is in the same XSk XDP_TX path: does libeth_xsk_tx_queue_bulk() in this
> file handle a flush failure in the middle of a frame correctly?

[...]

> This goes back to b3ad8450b4dc, and 90e5d84086d9 only covered the
> success exit. Would it help to free the popped frag (or put it back) on
> this error path, and handle the head's frags flag consistently?

This one is real too. It only happens when the XDP queue has no free
descriptor at all, and then the popped frag leaks, the frags after it
stay on the pool's list, and the head keeps its frags flag. It is not
related to the shared info, so separate fix on its own instead of
growing this series.


Bj=C3=B6rn
