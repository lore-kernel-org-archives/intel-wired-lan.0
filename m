Received: from smtp4.osuosl.org (smtp4.osuosl.org [140.211.166.137])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A94C2606A695
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 00:35:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=vD/Vw863;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=V68iE7tH
Received: from localhost (localhost [127.0.0.1])
	by smtp4.osuosl.org (Postfix) with ESMTP id 8CC234074F;
	Tue,  1 Dec 2026 00:35:27 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp4.osuosl.org ([127.0.0.1])
 by localhost (smtp4.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id whxVB-Ret49W; Tue,  1 Dec 2026 00:35:26 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp4.osuosl.org 1594A406D4
Authentication-Results: smtp4.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796085326;
	b=UKP8yDXHQLl8CqOFZ2l/a5AMsHWsycq57gHIyo8cw0KexkmOLmKxSwmJg2FfS5O55U3p
	 HP9Pp8EaeWc63acJsPnPpotEMIM6M8HJ/JJbpMZCgAc7GUS7WNwn2hgdvz7bQ9rpXZxnM
	 F9wd0gt70/YgiroAanTbCvGHqznPWNFxieP3osQqz9CELMMo74hIsWAOVz+BhQ8+3CAmw
	 5s/3wcdSZBK4Wso/7sPP6EPZUPER+r81N0wma3++6yqu4BjuEwmzcf7GlcbLru/F5j6Hh
	 7YqHLt775JAFGVJ2sExu5AucagYxwa4+98BqR+id/XxTtUz+6fM4gXvuc7HBOkCfMvA==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796085326;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=zFb46/6SNsEhk1LXRs73fCfpZzD/3yTI6XaWMWIIpX0=;
	b=Dou1HvAxoApMIP7FeeeQ0o3P+nd2k3bdbpAS5vPnI39pKmnf0T06O5xALwXagisn83mU
	 XVqb1TGoHeLKtmqnoWisd/Xp5Y+QjcxSIPZDCmfhGphOX2R3zOJDc/GflsHaqW/DmlJbs
	 oNmy721hQSIg5GZBTtaHwZzrd8iqAfhbPG6c4PoL1y3G0ElxaRBOF4ecEQm9OPsfEqD5c
	 s4caO8qv3ineaKU8Ypw/0+c/Bd1xo+TH67l8y7RS+sz00AgM4X92EaW99pMTJWoClMCAL
	 dnrCbwSXvedo11ALNdD/SJD2ALN0exkifwdmTxop0caE13Ybog6Ie2un6OIPBPNGTdA==
ARC-Authentication-Results: i=1; smtp4.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796085326;
	bh=zFb46/6SNsEhk1LXRs73fCfpZzD/3yTI6XaWMWIIpX0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=vD/Vw863DN0xt1UZg9JlS2f03f6zo7CY+zX9TlgjgdwXA972UywxnZmNnBQN5+6QW
	 uuxUGWydB5kJ/8qigSaVO4q4Y5Ia+K6pSZ/rTc7xilewpa4Jg2QtFnk/wCJ2PdgMMm
	 MAcymhHSLXZBM4fUT80hQLsSYKVteev5NFmUs7tlu2sXKIhUlCw8JBCy6NbpwAx3zj
	 m8PqWQCm/q7tG2F7/ARtDulyCHaGC7JgEvENsvbkPGJDvMf6hbK4I1qljZYwkSV5oz
	 CibxuESNMmkOVbeKgfh8WNeaU3AUfAx/6QNHuqn21YAWn3v0T1wbQYMbBSjkHN7EIX
	 mlwrdtM4clWdg==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp4.osuosl.org (Postfix) with ESMTP id 1594A406D4;
	Tue,  1 Dec 2026 00:35:26 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
 by lists1.osuosl.org (Postfix) with ESMTP id 9564B373
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:24 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 7BFF780F6A
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:24 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id DlUyf59T5Dlu for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 00:35:24 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org AB86E80F76
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=195.10.208.50
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.50;
 helo=mout-b-105.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp1.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=V68iE7tH
Received: from mout-b-105.mailbox.org (mout-b-105.mailbox.org [195.10.208.50])
 by smtp1.osuosl.org (Postfix) with ESMTPS id AB86E80F76
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:23 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-105.mailbox.org (Postfix) with ESMTPS id 4jdhkH6Txtz9tN6;
 Tue, 01 Dec 2026 01:35:19 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796085319;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=zFb46/6SNsEhk1LXRs73fCfpZzD/3yTI6XaWMWIIpX0=;
 b=V68iE7tHxyDSRyI+iuudawnNCHs3Dkow/0cY3WLVa+fWohRjYgchkIkVb5xm/lWVmFo0i9
 g68App3nHkb626W3tMxY9Oj0IxmAnjBN2EMFlbGZ3YGcVQYuslsJdVZRc0sz+8THjF7AKc
 ahCdUmmod8JJonTFyLVwamwAGtJ7mkNPdjxFpfq29KtaXQMehVwJDMt98aUr97ms7dWUaD
 4+Y5E8+IwVNL0sqsCJQ1Gj8XwTBVs4jeZD0VKUaT5C5JTv9wajRq0uYUibjyRLPYEpp2ac
 9SZZZ6xvEB6T079fLfIsjNKtp/j0/2SxdYZWN+sArgHVPCQemxUng8yYi2Ofhw==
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
Subject: Re: [RFC PATCH net-next 6/9] amt: KUnit cases for the offload contract
Date: Tue,  1 Dec 2026 01:34:53 +0100
Message-ID: <20261201003458.3731956-7-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107184437.2783174-7-omar@blockcast.net>
References: <20261107184437.2783174-1-omar@blockcast.net>
 <20261107184437.2783174-7-omar@blockcast.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 4jdhkH6Txtz9tN6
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
X-Spam-Status: No, score=-13.9 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Sat, Nov 07, 2026 at 06:44:28PM +0000, Omar Ramadan wrote:=0D
>  drivers/net/amt.c | 2062 +++++++++++++++++++++++++++++++++++++++++++++=0D
=0D
This puts 2062 lines of tests into amt.c, which grows to about 8.6k=0D
lines, roughly a quarter of them test code.=0D
Please move the suite to its own file and use=0D
VISIBLE_IF_KUNIT / EXPORT_SYMBOL_IF_KUNIT for the internals it needs,=0D
if cannot be avoided.=0D
=0D
As built today it also breaks the link. With AMT=3Dy and KUNIT=3Dm,=0D
AMT_KUNIT_TEST is m, and the built-in amt.o references symbols that=0D
exist only in kunit.ko:=0D
=0D
  ld: amt.c: undefined reference to `kunit_binary_assert_format'=0D
  ld: amt.c: undefined reference to `__kunit_activate_static_stub'=0D
  ld: amt.c: undefined reference to `kunit_kmalloc_array'=0D
=0D
The Kconfig entry comes from one of your dependency series, but this=0D
patch adds most of the code that trips it. Make the option bool, or=0D
for example make it depend on KUNIT=3Dy || AMT=3Dm.=0D
=0D
With KUNIT_ALL_TESTS=3Dm, as some distributions build, the fake provider=0D
and the suite ship inside the production amt.ko and run at modprobe.=0D
They change module-global state there: the provider list and the=0D
refused counter.=0D
=0D
Patch 3 also puts KUNIT_STATIC_STUB_REDIRECT into four production=0D
helpers. Since amt_ofl_op_overran() is one of them, I think the=0D
timing logic it implements is never exercised by these tests.=0D
=0D
Regards,=0D
Antonio=0D
