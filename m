Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2D9B606A329
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 00:35:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=gYnF8BEk;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=QoJGPIyr
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D52E480F59;
	Tue,  1 Dec 2026 00:35:19 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id 1Sy77w78HjOX; Tue,  1 Dec 2026 00:35:19 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 0BA5B80F6A
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796085319;
	b=TLrN9/L2bGXn/YqI/bmb1Xgj1nPjCHKcMeUN7PUEs/MhJds8F9ZCalph7YVg8xuaGavR
	 tipN3ZG3dd+RArxbqdonU4Ikh6/HoOs5fqE2RLJh+gQZIDLKG9gOoxsi/eilaFNZUOrns
	 vDA1pFi54fLDVFBUYHMS1sLdNSpovgTNUObTB73sI8OHItLPJPisA+WhTDiJLhkExMW+Q
	 BhsEfdSdipOLECIJjC3XDiZwTQSOAsNlFh0pOtsRepws0bL2tDrpQ4Qml2kQ898bx06qb
	 mhkQWqeGyhfJwSNAQ1ndYkCOBPOhl1SzUqBBBnDiMyNd9dpJGfnDb01ywlkOhpHznjg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796085319;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=NfzU5O0pXCPucBTa7AWhVzU32cZNjStJSPJ36yOTjvU=;
	b=HVmftezZBUr1tOOL2joE41C6hbUshB59fEQD1G7p0QnSrEcHrvXY/N2ldzn2GTiu1Rr8
	 x050o4nXW5w2Gipfpv/RUvY9xeKqhzkEKKuX//zybcUFpm+JzPvsTVogxw8YPR2B4biex
	 JQvevg3Ti+Uo8DKasd3pdmMCkWwvLk80lEQ88bKfue4KrRJXNew+kJlAPYZi5lGWhkbox
	 bldrX12RFw2hvTmV06yxdg6QS9LEkhut5tkf2bZYxhGXuMSXfetK5z3sT+WLIAAvswTMa
	 cRMGHt9LDQv3SysakkL+satWiKX7xQ3Lbh6Jg0aEEP55pTyIiJMkUXxNpU0Zv08HhHA==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796085319;
	bh=NfzU5O0pXCPucBTa7AWhVzU32cZNjStJSPJ36yOTjvU=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=gYnF8BEktBBo3h1tw3Yg9AhVzTx4KgCK0Zdj2eshjsZbD7fbknW1T3xp1imR2GkGI
	 7P0avKj0sNyaGPUsM0P2Hm/iA3JaLbhgTI6Vj+XSH+6ezzZoPWf6/AZjr67iPxKGCA
	 7tU9B9eaARs4kW9yJyUoIuTEZvyv0DrH3L8FHKG+wR6zCubw/MSNSR3RQxUYPnF0d4
	 VqryUKOi+AcgUpaUFRJnIAGl7bZrJRquXkc778ljHG55NyzkIhw+XQpZndKHa8tDP8
	 uEwQovyXRPt+pKqtqB8w4oS1X2yu+edQpH3bvPUq+W4ivXblkefvUUjbEBhvt7l5La
	 K6t05W4lKq8tw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 0BA5B80F6A;
	Tue,  1 Dec 2026 00:35:19 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [IPv6:2605:bc80:3010::136])
 by lists1.osuosl.org (Postfix) with ESMTP id 11443373
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:18 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id EBAE8607D4
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:17 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id GWJRSK2q_Lnp for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 00:35:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org BDF1F60730
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=195.10.208.62
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.62;
 helo=mout-b-202.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=QoJGPIyr
Received: from mout-b-202.mailbox.org (mout-b-202.mailbox.org [195.10.208.62])
 by smtp3.osuosl.org (Postfix) with ESMTPS id BDF1F60730
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:16 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-202.mailbox.org (Postfix) with ESMTPS id 4jdhk90Nb1zKm48;
 Tue, 01 Dec 2026 01:35:13 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796085313;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=NfzU5O0pXCPucBTa7AWhVzU32cZNjStJSPJ36yOTjvU=;
 b=QoJGPIyrUnFiLaDz0TSKscq9HM4zRMfqenpgHNG5CgFmWxomLYaN5cDav5HFpwFUJoHCZ8
 HR8GToojCxnRnsUuw74aKAU0ZrE/sAq0x3NkViIXgSuPzAlx/Jc1bKDtJlILRVNh/a2eXP
 y3ts357+yyzL4vvv0mgTyRDOFGRRq1TWAVNJ8BMlYW+3q9dEEVwcGkE+N78MJ5Vr3C4iHm
 h0878Kf7YvMO2qyApqBoR7KlHw6MlHCG61836BHKNl6vjppUm93XGVV9HwyI16I+6b5jW5
 yyTGEweQTy3F7gOtEkx12Oydqu9F+JOeoJ4AqkQtNE916QXhTaZ+3cK3UztaNA==
Authentication-Results: outgoing_mbo_mout; dkim=none;
 spf=pass (outgoing_mbo_mout: domain of antonio@mandelbit.com designates
 2001:67c:2050:b231:465::1 as permitted sender)
 smtp.mailfrom=antonio@mandelbit.com
From: Antonio Quartulli <antonio@mandelbit.com>
To: Omar Ramadan <omar@blockcast.net>
Cc: Antonio Quartulli <antonio@mandelbit.com>, Taehee Yoo <ap420073@gmail.com>,
 "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@google.com>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, netdev@vger.kernel.org,
 linux-kernel@vger.kernel.org, michael.chan@broadcom.com,
 pavan.chebbi@broadcom.com, saeedm@nvidia.com, leon@kernel.org,
 tariqt@nvidia.com, mbloch@nvidia.com, brett.creeley@amd.com,
 sgoutham@marvell.com, anthony.l.nguyen@intel.com,
 przemyslaw.kitszel@intel.com, intel-wired-lan@lists.osuosl.org,
 Ido Schimmel <idosch@nvidia.com>, Satish Kharat <satishkh@cisco.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>, Simon Horman <horms@kernel.org>,
 Shuah Khan <shuah@kernel.org>, Kees Cook <kees@kernel.org>,
 "Gustavo A. R. Silva" <gustavoars@kernel.org>,
 linux-kselftest@vger.kernel.org, linux-hardening@vger.kernel.org
Subject: Re: [RFC PATCH net-next 3/9] amt: offload group object,
 desired state and reconciler
Date: Tue,  1 Dec 2026 01:34:50 +0100
Message-ID: <20261201003458.3731956-4-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107184437.2783174-4-omar@blockcast.net>
References: <20261107184437.2783174-1-omar@blockcast.net>
 <20261107184437.2783174-4-omar@blockcast.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 4jdhk90Nb1zKm48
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 07, 2026 at 06:44:28PM +0000, Omar Ramadan wrote:=0D
> +static bool amt_ofl_op_overran(struct amt_offload_bound *b, ktime_t t0)=
=0D
> +{=0D
> +	u32 tmo =3D b->caps.op_timeout_ms;=0D
[...]=0D
> +	return tmo && ktime_ms_delta(ktime_get(), t0) > tmo;=0D
> +}=0D
=0D
This runs only after the op has returned, so it can't detect a wedged=0D
provider:=0D
=0D
- Hung op: the reconciler keeps st->mutex. amt_offload_teardown() then=0D
  blocks in mutex_lock(&st->mutex) with RTNL held, so any ip link del or=0D
  unregistration of the lower stalls RTNL system-wide.=0D
=0D
- Slow but successful op: amt_ofl_reset() flushes every object and=0D
  requeues every group. If the provider is consistently slower than=0D
  op_timeout_ms, the first replayed op overruns again, and the cycle=0D
  repeats with no backoff. Offload never engages. Selftest case 6=0D
  converges only because it sets stall_ms back to 0.=0D
=0D
Please drop the timeout and the reset/replay machinery (see 1/9).=0D
=0D
> +static bool amt_ofl_op_done(struct amt_offload_state *st,=0D
> +			    struct amt_offload_bound *b, u64 epoch, bool overran)=0D
> +{=0D
> +	if (overran)=0D
> +		amt_ofl_reset(st, b);=0D
> +	if (b->pub.epoch =3D=3D epoch)=0D
> +		return true;=0D
=0D
The ops are serialised under st->mutex, so the epoch only changes=0D
through the reset just above it. "Stale" is therefore exactly=0D
"overran", and the stale counter always equals the reset counter.=0D
I think the epoch is adding nothing here, no?=0D
=0D
> +static void amt_ofl_desync(struct amt_offload_state *st)=0D
> +{=0D
> +	if (st->desync)=0D
> +		return;=0D
> +	WRITE_ONCE(st->desync, true);=0D
=0D
Nothing ever clears desync: not teardown, not rebind, not provider=0D
re-registration. So one failed GFP_ATOMIC allocation in=0D
amt_ofl_member_add() keeps the relay in software until it is deleted.=0D
Meanwhile offload/bound reads 1, and a required-mode relay keeps=0D
carrier up. As your nomem comment already suggests, rebuild the desired=0D
state from the tunnel walk in process context, then clear the flag.=0D
=0D
> +	if (!st->enospc || !st->enospc_at ||=0D
> +	    st->hw_objs + max(st->enospc_at / 8, 1U) > st->enospc_at)=0D
> +		return;=0D
=0D
The hysteresis can park groups forever:=0D
- Every error parks a group (-ENOMEM, -EINVAL, -EIO), not only -ENOSPC.=0D
=0D
- A refusal with nothing programmed leaves enospc_at =3D=3D 0, so that=0D
  group is never retried short of a reset or a rebind.=0D
=0D
- On a steady or growing relay, hw_objs never falls by an eighth.=0D
=0D
- Endpoints added for the refused group stay programmed and keep using=0D
  the table that was full.=0D
=0D
- hw_objs mixes endpoints and groups, so endpoint churn can unpark=0D
  groups that were refused for a full group table.=0D
=0D
Retrying -ENOSPC on a timer with backoff and rolling back the unused=0D
endpoints would fix it. Better still, leave this policy to the driver.=0D
=0D
> +	hlist_for_each_entry(m, &tunnel->offload_members, tun_node) {=0D
> +		if (!memcmp(&m->grp->key, &gkey, sizeof(gkey))) {=0D
=0D
Every join and leave walks the tunnel's member list under st->lock,=0D
which is shared by the whole relay and taken with BH disabled. With=0D
max_groups at its policy limit of 4096, a gateway joining all its=0D
groups costs about 8M memcmp() calls with BH off (!)...=0D
Storing the member pointer in the gnode should make this O(1).=0D
=0D
> +static unsigned int amt_offload_op_budget =3D 1000;=0D
> +module_param_named(offload_op_budget, amt_offload_op_budget, uint, 0444)=
;=0D
=0D
Please drop the module parameter.=0D
=0D
The budget also doesn't bound teardown. A teardown waits on st->mutex=0D
for a running pass, which can still issue up to 1000 group_disable=0D
calls from its gone list, or an unbudgeted release after desync.=0D
Teardown then issues one op per remaining object, all with RTNL held.=0D
Calling ->flush() once at teardown would bound it.=0D
=0D
> +static void amt_tunnel_unlink(struct amt_dev *amt,=0D
> +			      struct amt_tunnel_list *tunnel)=0D
> +{=0D
> +	list_del_rcu(&tunnel->list);=0D
> +	amt->nr_tunnels--;=0D
> +	amt_ofl_tunnel_gone(amt, tunnel);=0D
> +}=0D
=0D
You list the tunnel-lifetime windows as inherited. In software a gnode=0D
added after amt_clear_groups() is harmless, because the fan-out walks=0D
tunnel_list. Here it becomes a member hanging off a freed tunnel that=0D
no later tunnel_gone removes, so the provider keeps replicating to a=0D
gateway that has left until the relay is deleted. That makes the net=0D
series a hard prerequisite, and member_add should refuse a tunnel that=0D
has already been unlinked.=0D
=0D
Regards,=0D
Antonio=0D
