Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE101606A69F
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 00:35:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=8jn+iEoV;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=uJitJVEt
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id D1EC880F55;
	Tue,  1 Dec 2026 00:35:23 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id l3-YzOJDTS_k; Tue,  1 Dec 2026 00:35:23 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 3EA6280F69
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796085323;
	b=Ib+HTB2/HFZnsJ0tAiPadOxpGdMmuvjCW0Lb8eNEfop4m6rCHmGgBCL2EJLWgLsK4Kn4
	 H5tkbVLmhi5a7vnBQAgK2wNnIdL3dbyn5AoR8s14FUUbjs6t4PH/4KQN+grFzT35Mh7J6
	 wibXkIKtDvh/ouu+x+oxERV3mnrgBfNEfp0tKuaLMlajQ+LCOYhZGgGlUhkgqK8+whMCu
	 q36TRJkOlPPqQC0l2drwyVW5n1A9/rf9N2r7CZNH3ZpD3E3dYBouw8dngc24NzaB/Zzmq
	 kWbqxnQp4thzPUb117eBRbTj0p/qmDGBu0daPgSh2iN2c1Oc9eojJ3A+FF2yUug1oBg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796085323;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=lJGkAP7NyGilvh3zd/sJgycc3sk8miLYqx80kqIMYqA=;
	b=HKiyT99BWkNcrl4oljhAHpRF9hgy5D9DuhpauZMIkzJBByHM7xYcF7l4lrGyFb1EHlod
	 kBnyVwRo5qeh9WGPyYZCQV66KLRgn6jP3ogeeDBLc/ZVS6jQ2ki6CliUk6QTkVr1mlj7A
	 9+mGQ2V4QyEHf2BRXIDqsZC86hzg4aBi+cdQHlQ29NEDLAfpDDBiSMjJX3qu0Ecymc2mW
	 xLiU3tc6fOAnWeaIMEkrjRlTrr0iTmlwPRvwoZa0lFeFA1E6RPiM8g4bVbY3KUcQ9t5z5
	 j9XlbOYvq5XU+dd3ETuXDxQu2XijT4/OboCoPq3RdCRt7mtd3esnFh/cuhxFftnJ8iw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796085323;
	bh=lJGkAP7NyGilvh3zd/sJgycc3sk8miLYqx80kqIMYqA=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=8jn+iEoVOjyDyL9fSZYgyZF4P2t+z6tvcbHvlNyXHILkOnraRudhTvPZDGgKYfQnl
	 zSHMdV0GqNNuGXjP50gfh3adVey5meSh91RXV3y7BIx4YRGJq6YhUPZrd5m/Ou02oX
	 pEwkeiaqERBGdFBC4FvuyggNlGHCnE7vwCN8IgaqwuwsQLQoavXG25UOCZJtouN0sw
	 UJrdyzLV+GMwwtOwjE3DxUn2cO9BfW3Fqm8SoKOh3u5sH9ltyo8YACWDameCkoSQT3
	 VacBDB0elemGlAuSFtItT58U1aDSJt330707oqlX80UIaLaym9wjBacXBZ5Y0BAuuT
	 4HwYL7a8+jllA==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 3EA6280F69;
	Tue,  1 Dec 2026 00:35:23 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id 1911249E
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:22 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id 0B54160730
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:22 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id RtSc2BSDiadY for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 00:35:21 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 2C909607E0
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=195.10.208.40
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.40;
 helo=mout-b-210.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=uJitJVEt
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 2C909607E0
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:20 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jdhkF3zdHzFpZl;
 Tue, 01 Dec 2026 01:35:17 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796085317;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=lJGkAP7NyGilvh3zd/sJgycc3sk8miLYqx80kqIMYqA=;
 b=uJitJVEtdGzEdUchaGFI6EaJfC+vS/asQXxfGuS0Ou85mHAgtikcvktXVd8fkqyim5QolA
 tJagYQz65r59qLtQthAJIJrm9W1N4ZG7RePE1mVKgvCaIwkHZOgP+UZzj+NWTj/SFA9jej
 INip6HtNdnXcGETGDcnsH/iEMhIDdJM9zqyK/H4aSkeOKRyUu1v7PDXKw/E/XkEyaPlBej
 1oseCzc+YHNSGjwuYXrCxL3pOl2eXcINVi6O28DoVOeKLfX0BHVqFWq0rN4jx/CMNY+XB/
 iInRBLOU3k4Ci9HS1yd74SIwEOXDAO1FD5aaGpR1BixaRUHBCh2PVncmzckNDw==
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
Subject: Re: [RFC PATCH net-next 5/9] amt: add IFLA_AMT_OFFLOAD_MODE
Date: Tue,  1 Dec 2026 01:34:52 +0100
Message-ID: <20261201003458.3731956-6-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107184437.2783174-6-omar@blockcast.net>
References: <20261107184437.2783174-1-omar@blockcast.net>
 <20261107184437.2783174-6-omar@blockcast.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 4jdhkF3zdHzFpZl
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
> +	[IFLA_AMT_OFFLOAD_MODE]	=3D { .type =3D NLA_U32 },=0D
=0D
Please use NLA_POLICY_MAX(NLA_U32, AMT_OFFLOAD_MODE_MAX) and drop the=0D
hand-written range check in amt_validate(). The range then shows up in=0D
policy dumps, and the extack comes for free.=0D
=0D
> +	if (nla_put_u32(skb, IFLA_AMT_OFFLOAD_MODE, amt->offload_mode))=0D
> +		goto nla_put_failure;=0D
=0D
Only the requested mode is reported. Whether the relay is actually=0D
bound, and on which path, is visible only in sysfs. Please add read-only=0D
attributes for both.=0D
=0D
amt has no changelink, so switching an existing relay to offload means=0D
deleting it and dropping every tunnel. Is that intended?=0D
=0D
The meaning of "required" is inconsistent. It refuses creation and=0D
drops carrier when there is no provider, yet a bound relay keeps=0D
carrier while it runs entirely in software after a desync, parked=0D
groups or a reset loop. Either enforce "required" in those cases too,=0D
or define it as "a provider is bound" and document that.=0D
=0D
Please describe the new uapi in Documentation/netlink/specs/rt-link.yaml.=0D
=0D
amt isn't there yet, so add:=0D
- an amt-offload-mode enum under definitions;=0D
- a linkinfo-amt-attrs set (name-prefix ifla-amt-) with the existing=0D
  IFLA_AMT_* attributes, offload-mode and the read-only state above;=0D
- a "value: amt" entry in linkinfo-data-msg.=0D
For rtnetlink the kernel policy isn't generated from the spec, so it=0D
has to match the NLA_POLICY_MAX above.=0D
=0D
Regards,=0D
Antonio=0D
