Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E24A606A332
	for <intel-wired-lan@archiver.kernel.org>; Thu, 17 Dec 2026 10:24:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=qUQpRV74;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCKzfqRR
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 722EC40F9A;
	Thu, 17 Dec 2026 10:24:10 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id KF5i-uYCW_gd; Thu, 17 Dec 2026 10:24:09 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 9887E40C39
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1797503049;
	b=iW4/C1q4jWhewwhMHj7AxToZTTcf57RT9xaP9veW2F+bnizQcmZZ4vzyrWP08X+7ztNm
	 BsQdQkZ/wrc07sZW4H/buEyc9dY/tZv0oNVaBfYo98CjSAdojueYCDti6NcXwvj9yERtF
	 N+GQJ3NhhX5Sdyp4NCYy7XzbwRLllzAIljAWx6HQLycae8don+JU43fMJdwf35DzaXdI7
	 wbD1+imuNZSlfeOiZYfuSNTiiDICCfTfXR+6BcK6yR22F57Rdbt/mb7h3JQ2feTS4H8J5
	 kgiMKS+GsbtODBg2eTfyofB7HJ9z8/as5wkHX6JVQytuje+dn5yRNnawe/2l7hT1q/w==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1797503049;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Message-ID:From:Subject:To:In-Reply-To:
	 References:Content-Type:Content-Transfer-Encoding:MIME-Version:Date:
	 X-BeenThere:X-Mailman-Version:Precedence:List-Id:List-Unsubscribe:
	 List-Archive:List-Post:List-Help:List-Subscribe:Reply-To:Errors-To;
	bh=ukynFzWm+7W7WtTdZ7JGxeXnUg/8g3D3Zfy238QAgko=;
	b=IUFI2X9PTVt8q69TkcaToWYLvE2Maw5qrl9j/hlyCevijYpgT1Nv3LZv3iFzqw/+YtMB
	 IrJRfnRZHkRk4IJ5h+V0S60Zrzo1Re+PjCVbki52vWAzkFXWvt79LWEq7ngPGr+Dxo+QQ
	 8JKX0EVxZJbwxvTIu6YUxAro0BqwIRy1UO7sJL/VEmI5H7Vz9q/Xtg+Sjgm1u+JV1GVRU
	 c+7bNTVF1rulRe4E+azHExKXMppQKW1zdUO+5EohPuMe/kQUOCQJF5oR+ZYxXuB1jN8lJ
	 qoKovjDDuJy2LC6UL2R6aHlTjaJfSqohPzxdtmxrzl8n8vhcu7vmcb73PLvf4P9vrbw==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	dmarc=pass header.from=kernel.org;
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bCKzfqRR;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1797503049;
	bh=ukynFzWm+7W7WtTdZ7JGxeXnUg/8g3D3Zfy238QAgko=;
	h=From:Subject:To:In-Reply-To:References:Date:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Reply-To:From;
	b=qUQpRV746iKRnt6CwL7EJlrZQOPlp35II9Wyoic2aXg8e9OyWqIyO9e0cTWjZjhaP
	 72Sk+1nYBuDMn6MwtTqL2L1ODyhvYjye/2pk5CgVLD7aD8zn6wHiEX+OLWHgP4Gm1v
	 f5/XVJxYUCDAAuoJuU4z4GEPrTfkWoVP9Rz3zuhUZEXNsBxhmX1nK+AUBJMIoHTjnw
	 InL8iOMi+LyVF5bvrTcqrpQnVTcFXnOoWagH/mwsIJsBDggJ0kYk+UBwMqMHN0Cjj+
	 /ttVF0yq1u3Ki2efPqbMpkU++Op+xRdg7DPaiJm5PvPKlJQkktzkUn3cwvVLqgf/3e
	 aZ27zGfcDG6yg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 9887E40C39;
	Thu, 17 Dec 2026 10:24:09 +0000 (UTC)
Received: from smtp4.osuosl.org (smtp4.osuosl.org [IPv6:2605:bc80:3010::137])
 by lists1.osuosl.org (Postfix) with ESMTP id 74BA7105
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:04 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp4.osuosl.org (Postfix) with ESMTP id 5ABF540C06
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id BWDUgXaeV367 for <intel-wired-lan@lists.osuosl.org>;
 Thu, 17 Dec 2026 10:24:03 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 426D840C03
Authentication-Results: smtp4.osuosl.org; arc=none
 smtp.remote-ip="2600:3c04:e001:324:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c04:e001:324:0:1991:8:25; helo=tor.source.kernel.org;
 envelope-from=sashiko-bot@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp4.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp4.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=bCKzfqRR
Received: from tor.source.kernel.org (tor.source.kernel.org
 [IPv6:2600:3c04:e001:324:0:1991:8:25])
 by smtp4.osuosl.org (Postfix) with ESMTPS id 426D840C03
 for <intel-wired-lan@lists.osuosl.org>; Thu, 17 Dec 2026 10:24:02 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DE54E60619;
 Thu, 17 Dec 2026 10:24:01 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 83ABF1F00936;
 Thu, 17 Dec 2026 10:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797503041;
 bh=ukynFzWm+7W7WtTdZ7JGxeXnUg/8g3D3Zfy238QAgko=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bCKzfqRR/TiLn3YP+9sNQavU1B1i3KlECin4q5ARBjr9GtWAjwuXjkB/70d5Vx9Sa
 Y6v3p5CnS15UvLCMrksu111l6RD5yhS/dwcseLmMC01IxGpe9lTPfD7V9tr/dlbqnG
 JbjVl8lFGDsLumI9P87Q5oHt0DwzLQpwX3vDDZ0WHJo4cqRKRUGn0sPuWQBF7qnQVl
 1nk+6V4f9mQ8SI6tM052BmIwYXRshidHyxwTM6tPcyFrRN7P2g6G1g2Zdgfq0cPiJi
 5zhpJd7hE8jhhQLtyhGZrzhrJ99fmEarstDhCIJyB0Bxe0pv1Be3vuRwyWRYo87o+Q
 q1iiYylK0mB+w==
Message-ID: <sashiko-outbox-275032@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH iwl-next v2 14/14] idpf: psp: add psp tx key registration
To: "Stan Iliev" <stani@google.com>, intel-wired-lan@lists.osuosl.org
In-Reply-To: <20261216102331.1525250-15-stani@google.com>
References: <20261216102331.1525250-1-stani@google.com>
 <20261216102331.1525250-15-stani@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 10:24:01 +0000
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
Reply-To: sashiko-reviews@lists.linux.dev
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] idpf: idpf_psp_queue_insert() wakes work unconditionally and
  cancels backoff
--

commit c83ec36e18c43069c601b007136b06e549c2231e
Author: Stan Iliev <stani@google.com>

idpf: psp: add psp tx key registration

This commit adds idpf_psp_queue_insert() to queue PSP TX keys for SADB
insertion, tracking reserved and used SADB entries and refusing new keys
with -ENOSPC when the SADB or insertion queue is full.

> diff --git a/drivers/net/ethernet/intel/idpf/idpf_psp.c b/drivers/net/eth=
ernet/intel/idpf/idpf_psp.c
> index bee8577845d61..795649798d37e 100644
> --- a/drivers/net/ethernet/intel/idpf/idpf_psp.c
> +++ b/drivers/net/ethernet/intel/idpf/idpf_psp.c

[ ... ]

> +int idpf_psp_queue_insert(struct idpf_adapter *adapter,
> +			  struct idpf_psp_tx_key *key)
> +{
> +	struct idpf_adapter_psp *psp =3D &adapter->psp;
> +
> +	spin_lock_bh(&psp->insert_lock);
> +	if (idpf_psp_sadb_full(adapter)) {
> +		spin_unlock_bh(&psp->insert_lock);
> +		atomic_inc(&psp->keys_refused);
> +		return -ENOSPC;
> +	}
> +
> +	atomic_inc(&psp->sadb_used);
> +	idpf_psp_tx_key_get(key);
> +	list_add_tail(&key->ins_node, &psp->ins_list);
> +	WRITE_ONCE(psp->ins_queued, psp->ins_queued + 1);
> +	spin_unlock_bh(&psp->insert_lock);
> +
> +	idpf_queue_psp_work(adapter);
> +
> +	return 0;
> +}

[Severity: Medium]
Should idpf_queue_psp_work() be called unconditionally on every queued
key?

While an async insert request is in flight (psp->insert_req !=3D NULL),
psp->work is idle for the mailbox round-trip, so each queued key wakes a
kworker that takes insert_lock and del_lock only for
idpf_send_insert_psp_keys() to do nothing.

Because idpf_queue_psp_work() uses mod_delayed_work() with delay 0, it
also cancels the IDPF_PSP_RETRY_MSEC backoff timer scheduled by
idpf_psp_insert_requeue(), causing immediate retries on every incoming
key after an allocation or mailbox send failure.

Since idpf_psp_insert_keys_cb() and idpf_psp_insert_requeue() already
schedule psp->work when clearing psp->insert_req or retrying, only
calling idpf_queue_psp_work() when !psp->insert_req && !psp->ins_queued
before incrementing psp->ins_queued would avoid both issues.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216102331.1525=
250-1-stani@google.com?part=3D14
