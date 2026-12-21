Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 296A9606B9A0
	for <intel-wired-lan@archiver.kernel.org>; Mon, 21 Dec 2026 18:44:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=mTYtuWaV;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=A8o+LtWc
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 08D22605FF;
	Mon, 21 Dec 2026 18:44:32 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id dzh6RRPE8d4n; Mon, 21 Dec 2026 18:44:31 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 7E64260603
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797878671;
	b=nTGTHgdlR+Q3IS4R8/pq/eHzt9zutwMDvyGevkgJ+10YrQ9AzHxY3N/I2/sgH+fsp4SN
	 +T2hEP/MJQo9mkOBcXDQOB3Dz/r/tEj8LF/Md+Pa9ESeRw6Dm6z1rfuYXboNmV9YGL/Dz
	 Rhkz/MU9CNABSMXV+xa3yYBdwijlBgE/qddCu1Cka4UOtcv3UvoFhq5c47aQFVt5h1YKg
	 TwUK1rz1hAGY0b/jj9Tq5yR7ZJugFHbuU6QyeY/UydDwsfJV8T7bObhdG5JskLq2I4vx3
	 Dh4F1KwFt+4v0wkGUqOOmIrSNDiSIW9FIQZdN3iuu7ZZZSaXQFrU3uur1ltsKlPps9Q==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797878671;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:
	 In-Reply-To:References:Auto-Submitted:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	b=cktceKoZ1aiisU2sz/D6G7H8V+iuULqQ2+vnWF4RKgUdlWKjknsVF5NI77u/NuPgi0DJ
	 5/1JFAJKvWAqrqPL/VTwOEYQMpj8VW9csryJY40gde/cHFHuw+0OzSB8aqc7pmz59abTB
	 SXXoo/PwIBc3Mjs3meV6PYqbu0Xf4q9GNz5gGniO9LzX8UIdg6ui/CdrEkzXb9e3ttB03
	 4OCAvjJ3ODGomooOSarUCrf7bDaeqQK0fm9YWqjwF9dpRZ/ytVeyNTWO6X2n9ZGDF2XMP
	 KOHEOyod8jz/5LcY/v6Bbb5jGijHoSPtq3N8cXFrUY7aJJdsk/ie+gf/wYxuMu4mRSQ==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797878671;
	bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=mTYtuWaVc+TMMioQO5JFrRNprGgYQCwoptnO6fotdNp0tkZFPzt7HOzsw9K5L7/dw
	 jwSClwc4vUf2Ko3PBFoLrBCfFR6n9F89DVD/Y9NmGmVCfUHauaDzigGaCeC8Yg0l14
	 Ukv+e38gJL8O1l5DxXY7WPoyTEeYhjol78QIktm++1Ibao+ILlsHlUF9wHPjKSFez3
	 SreWIWDnKz09QR13ykWxAK7zcOnBUo3Nj55CsLgQTmphlcMthRWVIfY//KC0R5FyzS
	 g8w57TnLmWdOkGr5MEgex8rgproZTuvHegmhM50rZaYlx3QKDXe/YCOv652rFKeRPz
	 VRmfapR8uvgdQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 7E64260603;
	Mon, 21 Dec 2026 18:44:31 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
 by lists1.osuosl.org (Postfix) with ESMTP id B21256C
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:44:29 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id A3F7440323
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:44:29 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id UkQQB2oLv1Ey for <intel-wired-lan@lists.osuosl.org>;
 Mon, 21 Dec 2026 18:44:29 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org D4061402D3
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=netdev-bot+sinfo@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256
 header.s=k20260515 header.b=A8o+LtWc
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id D4061402D3
 for <intel-wired-lan@lists.osuosl.org>; Mon, 21 Dec 2026 18:44:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 2AC376273F;
 Mon, 21 Dec 2026 18:44:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 58FA81F000D9;
 Mon, 21 Dec 2026 18:44:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797878665;
 bh=sS9FIrfW22SIhehTvpH3rdvmtslwIeEYozBr0OvaZe8=;
 h=From:To:Cc:Subject:Date:In-Reply-To:References;
 b=A8o+LtWcApuS//Qy9CxQMh/fNzVFCho5bycmKGFUXhbGwg1hE+Nj71gXGCP+Pi1dE
 Tu3xz33C1fhsFfrYeN8I7ETGzTF+q/CpTf8P0fiJpf65EUn3o79K0JI18TCklB0wly
 Lbj3cKyV18ICxhBd94YYGEd0W2BclbzqVnytBOVZ1MGIOs6EbsRnzIFaLNWLcYR4PE
 01EnK9a13og6YPry/gXTmsQZuF/mYBI2gt3nA8WLklYoBk7GQHH0+GXNlzLtN20HCb
 Kpdb4HMH7u2CQymO2tiKEzxO1Hl1qWuwYZUmIU7R3RNhNs1a1NU1ou0GbhhrL1WEu3
 Um70OORywVbmA==
From: netdev-bot+sinfo@kernel.org
To: Graeme Smecher <gsmecher@t0.technology>
Cc: netdev@vger.kernel.org, bpf@vger.kernel.org,
 Daniel Borkmann <daniel@iogearbox.net>,
 John Fastabend <john.fastabend@gmail.com>,
 Stanislav Fomichev <sdf@fomichev.me>, Martin KaFai Lau <martin.lau@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Andrii Nakryiko <andrii@kernel.org>,
 Eduard Zingerman <eddyz87@gmail.com>,
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, Song Liu <song@kernel.org>,
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
 Emil Tsalapatis <emil@etsalapatis.com>,
 Ihor Solodrai <ihor.solodrai@linux.dev>,
 "David S. Miller" <davem@davemloft.net>, Eric Dumazet <edumazet@kernel.org>,
 Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
 Willem de Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>,
 Jesper Dangaard Brouer <hawk@kernel.org>,
 Magnus Karlsson <magnus.karlsson@intel.com>,
 Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
 =?utf-8?q?Bj=C3=B6rn_T=C3=B6pel?= <bjorn@kernel.org>,
 Tony Nguyen <anthony.l.nguyen@intel.com>,
 Przemek Kitszel <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, intel-wired-lan@lists.osuosl.org,
 Joshua Washington <joshwash@google.com>,
 Harshitha Ramamurthy <hramamurthy@google.com>,
 Gerhard Engleder <gerhard@engleder-embedded.com>,
 Alexander Lobakin <aleksander.lobakin@intel.com>,
 Dima Ruinskiy <dima.ruinskiy@intel.com>,
 Jacob Keller <jacob.e.keller@intel.com>,
 Jeroen de Borst <jeroendb@google.com>, Kurt Kanzenbach <kurt@linutronix.de>,
 Praveen Kaligineedi <pkaligineedi@google.com>,
 Sriram Yagnaraman <sriram.yagnaraman@ericsson.com>,
 MD Danish Anwar <danishanwar@ti.com>, Roger Quadros <rogerq@kernel.org>,
 Meghana Malladi <m-malladi@ti.com>, David Carlier <devnexen@gmail.com>,
 linux-arm-kernel@lists.infradead.org, Lorenzo Bianconi <lorenzo@kernel.org>,
 Ankit Garg <nktgrg@google.com>, Jordan Rhee <jordanrhee@google.com>,
 Philippe Schenker <philippe.schenker@impulsing.ch>,
 Sergey Temerkhanov <sergey.temerkhanov@intel.com>,
 Aleksandr Loktionov <aleksandr.loktionov@intel.com>
Subject: Re: [PATCH net v4 0/9] xsk: fix leaks and Tx cleanup with zero-copy
 XDP_TX
Date: Mon, 21 Dec 2026 18:44:22 +0000
Message-ID: <179787866283.382735.17423169159874287954@kernel.org>
In-Reply-To: <20261221183927.15351-11-gsmecher@t0.technology>
References: <20261221183927.15351-11-gsmecher@t0.technology>
Auto-Submitted: auto-generated
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-7.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi!

This is an automated message. This series looks like a fix, but its
commit messages seem to be missing some information:

 - How the issue was discovered, e.g. hit in production, hit during
   development, syzbot report, manual code inspection, LLM or static
   analysis tool scan.

Please do not repost the series just to address the above. Instead,
reply to this email with the missing information, so that reviewers
can take it into account.

*IMPORTANT*: If you do repost (for other reasons) - please include
the relevant info in the cover letter or commit messages.
-- 
The evaluation is done by an LLM so it may be wrong, if you think
that is the case please reply and explain.
