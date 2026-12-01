Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB94C606A32D
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 00:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5HV3ryZI;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=qqpfaPmW
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id B90BA607F0;
	Tue,  1 Dec 2026 00:35:18 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id j966CwMysomi; Tue,  1 Dec 2026 00:35:17 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 270F5607E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796085317;
	b=b15T4Rm/0ULMhou9FcXcJUgHe7aLlL+AjeKZ8EialPQvTRnGUu2+j3yhEbrKUB8IBWqi
	 0XH5kfZFL6Ls/Y9KO6VemuhJ8dc3EyVCOWcCQslbxKWySXS0+EJeoFztnMwAsspoQznqo
	 zp6aHH57+L8VFDWBaRKbjjsT8iUesarsR0/IU7hNUf6evnZ1w9dfU7W2GDCCV8p/Xj2LC
	 zV+5Ou6Eggrdy/LOdTC5qIsPjJL3MBRWlB3MuTnCpbW0Qkw0PuMWpDJ2OzITWlkWfm+pv
	 MQbPF8mB8/d4cs8HAGMt3eJUthUtY6GNfmy74ix1phgRRREJ9ABWx6o7BxjSyASbKLA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796085317;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=pe3bK2POPmaAntDlcklDyapugT4/ZMq4N97C37Ve+sY=;
	b=D4ZcloFDBlMPWJ3TrJ6GXVr6IjGOBY4jdmdcoLL1fD2RsC19uhNnMpys5QwL96+rIwN9
	 L9cdCf6lS2KXgJLnD+dU3oc8hTC0oGB5jIsp1rtLTGSRJuw6hUAC9gG73r191rJpdko+0
	 D4fICTgBTXJrrsqmTkD7QkS0iV9jBrjHNVbZAnRNud/ag6S33bBvgKWMPUA8cekY6tXUk
	 1S28SGDW2TdQtawD9961ECp64anQl6mAtSgvy3wAbo2sra6Ys2orK9Sq0YZFelJuAN9eG
	 QnseFHwduuj2NO2Vah8UtEae7C5dpLGC8N3R4HHjMh9ROHSk9JlukYvCd4Il78XSOiw==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	dmarc=none header.from=mandelbit.com;
	dkim=pass header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=qqpfaPmW;
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796085317;
	bh=pe3bK2POPmaAntDlcklDyapugT4/ZMq4N97C37Ve+sY=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=5HV3ryZIBff+JTEDgwPV6hH1DQ54zoZYDCkkvVaG70YJWkMZNVylwaqBzW7SenxG3
	 xvJKIFF1i7JWPkhO5mEJmxGxj0ImqJwmucW1PYh/sYN5IAXs2xC5NSBRvhOKNjtH9K
	 ajkQPKQeokzt/Ow2HrE+qQrckA2UZPW2CpBBwfH3AJDWLW6+MJmj6ANbjsJbWks8ux
	 ZGse0s+RonO6p2EFSbmBxla7vOSlR+bUYT6qRPPkz7KOIbisMyO37dBysOmRX5oy6J
	 IvNcFulfwlbrWsPBlHUeF1wVaEdIjPLpv8Cxht0V4B8LxTzj/ROgrRpKJR3axAV+ry
	 JBYt/O6JijVfQ==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 270F5607E0;
	Tue,  1 Dec 2026 00:35:17 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 5939E49E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:15 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 4B411607D4
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:15 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id iHUETtxE7dOi for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 00:35:14 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2863260730
Authentication-Results: smtp3.osuosl.org;
 arc=none smtp.remote-ip="2001:67c:2050:102:465::110"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2001:67c:2050:102:465::110; helo=mout-b-110.mailbox.org;
 envelope-from=antonio@mandelbit.com; receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=qqpfaPmW
Received: from mout-b-110.mailbox.org (mout-b-110.mailbox.org
 [IPv6:2001:67c:2050:102:465::110])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2863260730
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:13 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-110.mailbox.org (Postfix) with ESMTPS id 4jdhk63YP2zNl43;
 Tue, 01 Dec 2026 01:35:10 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796085310;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=pe3bK2POPmaAntDlcklDyapugT4/ZMq4N97C37Ve+sY=;
 b=qqpfaPmWJBoQVYL69P7utBfFzVBvtTwADxJ9MIywRK4v9Ei4tj9B6bnoum+NhdahRgIrft
 ddKd4HHLn1LT089QSMTRuvP5LoY0ZaW+4XKL2dMvh9R5Plu9zXuYM9B5BSxy6fvdWTcRD9
 enyv6U7CbBfFKOXuf/e+tSITgRzk4WQD2S2hWyL4jd1HaS6cuuoqARivoXW1akPNbh7VJk
 fPrv1o/y6lXl++l+r0sKEXhqyihBqn7dgg4rEZN0mHDSVagpfLQh3T4RYbhVsIM8RSN52m
 OoGGlBDNNlxm13j+u0jj4qBqxSM2ehc5ecxm5wTjyRk1N8lv2KuXojQDbfIZOg==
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
Subject: Re: [RFC PATCH net-next 2/9] amt: offload provider registry and
 lower-device lifecycle
Date: Tue,  1 Dec 2026 01:34:49 +0100
Message-ID: <20261201003458.3731956-3-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107184437.2783174-3-omar@blockcast.net>
References: <20261107184437.2783174-1-omar@blockcast.net>
 <20261107184437.2783174-3-omar@blockcast.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 4jdhk63YP2zNl43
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
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 07, 2026 at 06:44:28PM +0000, Omar Ramadan wrote:=0D
> +static int amt_offload_required_refused_set(const char *val,=0D
> +					    const struct kernel_param *kp)=0D
> +{=0D
> +	pr_warn("offload_required_refused is read-only; ignoring \"%s\"\n",=0D
> +		val ? val : "");=0D
> +	return 0;=0D
> +}=0D
=0D
netdev doesn't take new module parameters :)=0D
And this one is a counter that is global across network namespaces.=0D
Please drop it; if the counter is needed, report it through netlink (as=0D
discussed in the cover letter).=0D
=0D
> +static LIST_HEAD(amt_offload_providers);=0D
=0D
The comment above calls this an RCU list for readers outside RTNL, but=0D
there are no such readers: the only lookup asserts RTNL. A plain list=0D
is enough, no?=0D
=0D
> +	p->lower =3D lower;=0D
> +	p->ops =3D ops;=0D
> +	list_add_rcu(&p->node, &amt_offload_providers);=0D
=0D
There is no reference on @lower and no reg_state check. A provider that=0D
registers too early or too late leaves an entry that can later match a=0D
reused pointer. The lookup also matches the relay's stream_dev exactly,=0D
so a relay on a VLAN or bond over the capable port can never offload.=0D
=0D
> +	/* 1. Stop admission and wait for every ops->xmit already admitted. */=
=0D
> +	WRITE_ONCE(b->admitting, false);=0D
> +	synchronize_net();=0D
[...]=0D
> +	RCU_INIT_POINTER(amt->offload, NULL);=0D
> +	synchronize_rcu();=0D
> +	kfree(b);=0D
=0D
This costs two grace periods per relay under RTNL, the second one a=0D
plain synchronize_rcu(). Unregistering a provider or a lower that=0D
carries N relays therefore costs 2N grace periods under RTNL. After the=0D
first grace period no reader is inside xmit; later readers only need b=0D
to stay allocated, so kfree_rcu() can replace the second one. Clearing=0D
admitting on all relays first and waiting once would remove the=0D
remaining N-1.=0D
=0D
> +	err =3D amt_offload_attach(amt, extack);=0D
> +	if (err) {=0D
> +		netdev_upper_dev_unlink(amt->stream_dev, dev);=0D
> +		unregister_netdevice(dev);=0D
> +		goto err;=0D
> +	}=0D
=0D
A refused required-mode relay is registered and then unregistered, so=0D
userspace sees RTM_NEWLINK and RTM_DELLINK for a link whose creation=0D
failed. The provider lookup needs only stream_dev; please do it before=0D
register_netdevice().=0D
=0D
> +static const struct attribute_group amt_offload_group =3D {=0D
> +	.name =3D "offload",=0D
> +	.attrs =3D amt_offload_attrs,=0D
> +};=0D
=0D
New per-netdev sysfs won't be accepted (as per the cover letter comment).=0D
Also, this group is in amt_groups, so it shows up on gateway-mode devices=0D
too.=0D
=0D
> +static int __maybe_unused amt_offload_track(struct list_head *list,=0D
> +					    void *handle)=0D
=0D
Patch 3 deletes this helper, struct amt_offload_ref and the two lists.=0D
Please don't add code that the next patch removes :)=0D
=0D
Regards,=0D
Antonio=0D
