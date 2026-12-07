Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E465606A31F
	for <intel-wired-lan@archiver.kernel.org>; Mon,  7 Dec 2026 10:32:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=sGdmlP15;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJZxe44v
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 7A99180F39;
	Mon,  7 Dec 2026 10:32:11 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id HP1_dJA6M6V3; Mon,  7 Dec 2026 10:32:10 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org BF87080F6B
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796639530;
	b=eHFhHs1Wzqa6oMk0PEp4AnItWZhZJmFUFDxScawzibiLr/N+fZsrGByHTXEyQu/3pmzZ
	 vyN4OBj5yhvqOyNQdY9hc4/Y2pkqxwJC9jx0sTI6CN2hZ5uL8kv8j7WBk+9nxcWoa0lzV
	 Qk5gWyeOci4Mtz3TK1IyUrV82ttENKTQBSEfatBlf1qpzgv/22YKJU96Divi+VBnQkZa9
	 cOHMzwtXyu6BCJr6CWPrn4xl7J/q+RkOIvUwZUz+5mB1n3B4u2zXSYidUuTHZ0dj+JZJ1
	 O7yfmVyhLkLYG3tY/5eme+HfGz7FMrBxfjpq5Jmf75V8vb1t5h1jdfuWvRuSaB4ThOw==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796639530;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:In-Reply-To:References:
	 Date:Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Errors-To;
	bh=mhXX4uyL9fMUBq5OnjkXS9eLGGyS3lnHrrlBgDDDn0k=;
	b=CMNb63tSr0wUANgjZpA3ypyajYQ0PdmotLImYxS0IHVW7tOnT+lEQxaAhflXpCHgwKW5
	 3NG/eFsNUe/XlfxaaGbGqgdTdygNauyaBChpa//e4U1jeXia68IObXTbXvbQjA6zu+2wU
	 oz9YU3M7utfq5JDETjE1xKEtEThOAOaKu5J5of/H6+GyD9fGccXCuOCtLAT5myDVAJuwi
	 /2Z2/X5Ez3yay7wuumIrmeIMUaSUKdGz+2m8XrUQG7fB/0DwK0evYQUCwgTmU1th7FzqI
	 4XXLET3oTughn7HxJA4nxkn5bXSi5dt8C6Q7Bloa8FvzSmb7MTEZpP9wawyqLYEUKeA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796639530;
	bh=mhXX4uyL9fMUBq5OnjkXS9eLGGyS3lnHrrlBgDDDn0k=;
	h=From:To:Cc:Subject:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=sGdmlP15iUHB7zTmIYRxv2xYv+Rq5PyQgj196W4RRyitK+J6BrfejXgDeBYpQ2Xzq
	 5ymWAlv5WXlmzBant5/E42Lwf1S7Vuckccqg4pBxgJ4Cf+hmje7tBD3nXe/OBs2d2O
	 tOlW+cGGTkkbGNDT/9fYv8q7BQu+9wOv6iRMVGVY5CXDpDmSXrx7+mDPthMJ5R7mt5
	 nX3j2pa7nPrua9D5y+CHsUaOoOHhxuWcfu/eEsP7i/1o3HTOuWIU0e1hQQFRYaT87k
	 kJoPNIGIXrix4DLSZxEQcZsotnbxq+phfqtbTZraW/we6F2X37WmBiOStM+ALLog0b
	 EtGjQ9yEHMt9A==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id BF87080F6B;
	Mon,  7 Dec 2026 10:32:10 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 1EB1625C
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:32:09 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 1ABB0400C2
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:32:09 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GJnukQjL3meD for <intel-wired-lan@lists.osuosl.org>;
 Mon,  7 Dec 2026 10:32:08 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 5EB2440085
Authentication-Results: smtp2.osuosl.org;
 arc=none smtp.remote-ip=172.234.252.31
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=172.234.252.31;
 helo=sea.source.kernel.org; envelope-from=bjorn@kernel.org;
 receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=bJZxe44v
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 5EB2440085
 for <intel-wired-lan@lists.osuosl.org>; Mon,  7 Dec 2026 10:32:07 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6667740242;
 Mon,  7 Dec 2026 10:32:07 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 999A11F0093B;
 Mon,  7 Dec 2026 10:32:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796639527;
 bh=mhXX4uyL9fMUBq5OnjkXS9eLGGyS3lnHrrlBgDDDn0k=;
 h=From:To:Cc:Subject:In-Reply-To:References:Date;
 b=bJZxe44vrmZPvlM0yd9lhfOHBNtQK/hLsgGP6qI0D4rxzl3/WvJgs7pKgQFsAJNPz
 +jOC61Pipe/lFrsF3BxYztZvlxC2WidaOZQxscB3wKzGO7bN+9OFdxp3Z/tgMEOgM3
 hEulv6vKLquD1uhMZ3lczZbKLgC7yAEG45oOokZmmLJjqYbgUBQ/7QHUrwfpHJSYtO
 5gzzuQSIdNnKNq5SJcLXqeEnBEnL75JvI78KVQJsQPvi6LBLmNvCJc3lrmtCtTSahZ
 TQ5XVnuLVIB/YaGvHvIJ3nwKybf2PIQO+SA6Oyqt1F53T63bK7T6c5ncHGbslJSSJM
 +7DHnCWcl1hCQ==
From: =?utf-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
To: netdev-bot+sashiko@kernel.org
Cc: magnus.karlsson@intel.com, maciej.fijalkowski@intel.com,
 aleksander.lobakin@intel.com, ast@kernel.org, daniel@iogearbox.net,
 hawk@kernel.org, john.fastabend@gmail.com, andrii@kernel.org,
 eddyz87@gmail.com, memxor@gmail.com, davem@davemloft.net,
 edumazet@kernel.org, kuba@kernel.org, pabeni@redhat.com,
 willemb@google.com, andrew+netdev@lunn.ch, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, netdev@vger.kernel.org, bpf@vger.kernel.org,
 horms@kernel.org, sdf@fomichev.me, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, jolsa@kernel.org, emil@etsalapatis.com,
 ihor.solodrai@linux.dev, intel-wired-lan@lists.osuosl.org,
 clecigne@google.com, michal.swiatkowski@linux.intel.com,
 sriram.yagnaraman@ericsson.com, kurt@linutronix.de, michal.kubiak@intel.com
Subject: Re: [PATCH net v4 1/5] libeth: xdp: Count completed XDP_TX buffers up
In-Reply-To: <179648385109.3146.5021762353826565156@kernel.org>
References: <20261204142030.626820-2-bjorn@kernel.org>
 <179648385109.3146.5021762353826565156@kernel.org>
Date: Mon, 07 Dec 2026 11:32:03 +0100
Message-ID: <87zeuhxty4.fsf@all.your.base.are.belong.to.us>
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
X-Spam-Status: No, score=-6.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Oh my... back to v3.

netdev-bot+sashiko@kernel.org writes:

> [Severity: High]
>
> The counter is exact now, but can idpf_xsksq_complete_slow() tell non-XSk
> XDP_TX frags apart from XSk xmit descriptors?

[...]

> For a frame with m frags, would the XSk completion ring producer move m
> entries past what was reserved?

Yes, I think so. libeth_xdp_tx_fill_buf() sets a type only on the head,
so the frags of a non-XSk XDP_TX frame are EMPTY, and the XSk slow path
counts them as XSk completions. This patch is not needed for that. Today
the slow path runs on every completion after the first XDP_TX, so it can
already happen.

> [Severity: High]
>
> Can xdpsq->xdp_tx still drift when a non-XSk XDP_TX frame is only partly
> sent?

[...]

> Each such event leaves the u32 xdpsq->xdp_tx lower by the number of missi=
ng
> frags. On an XSk XDPSQ, could xdp_tx then read 0 while that many XDP_TX
> buffers are still in flight?

Yes. With the sign fixed, a short frame can bring the count to 0 early,
and idpf then takes the fast path with XDP_TX buffers in flight. That is
worse than today, where the count only grows and the fast path never
runs.

So I'll drop this patch from the series. The in-flight count on a mixed
idpf XDPSQ needs more than the sign. The frags of non-XSk frames need a
type, short frames must count only what was sent, and the queue must be
cleaned by the right routine. That is an idpf/libeth fix on its own, and
it needs testing on idpf, which I don't have. Intel folks, could one of
you take it?

The rest of the series does not depend on this patch. The next patch
keeps the old sign, and only stops libeth from reading the shared info
at the bulk flush.

> [Severity: High]
>
> This is a pre-existing issue and was not introduced by this patch. Can an
> XSk-mode idpf XDPSQ be cleaned by idpf_xdpsq_complete() instead of
> idpf_xsksq_complete()?

[...]

> Does that hand a struct xsk_buff_pool to the DMA API as a struct device?

From reading the code, I think it can. In struct idpf_tx_queue, dev and
pool share a union, and idpf_xdp_tx_prep() calls idpf_xdpsq_complete()
in both modes. This series does not touch it, so I'll leave it for the
idpf folks, together with the fix above.


Bj=C3=B6rn

pw-bot: cr
