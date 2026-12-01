Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CB6B606A33B
	for <intel-wired-lan@archiver.kernel.org>; Tue,  1 Dec 2026 00:35:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5K76JSVD;
	dkim=pass (2048-bit key, unprotected) header.d=mandelbit.com header.i=@mandelbit.com header.a=rsa-sha256 header.s=MBO0001 header.b=RvebpbA/
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 78BE280F55;
	Tue,  1 Dec 2026 00:35:16 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id tX4lMZRajqh0; Tue,  1 Dec 2026 00:35:15 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 880FE80F58
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796085315;
	b=j4M3uwaX7A8VMP3XQwdk4XZb5ApdKK/epIbxrArdxW/Wxcny9RSTEVd2gGQZOUxQFFpz
	 tyOobTLgbjpjOJW/hNFq3ojJvVu3/6UIArqMNX6hoO0yl1RIAdXuWmd11uEM8n2ksCCIV
	 nkUI+EVwf+y/hSLj1F4c1ERXmlyYx5ZQUcAWlLoMKkHQmq2O154EOhn7k0Leat0PjFFpv
	 jAM7/FMvQ5PZqCu41VLmrfmIPwhWEXI9tFJIJhY4vbiiBH1xZEO20CoAu5QnK+/1roaH8
	 lSrt2gt8Vy2f8BP9Fyp8ziywbsJATlaipDnhDPgRd9UhRoxE3rIyAdYS8k+VIjENQpg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796085315;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Rspamd-Queue-Id:X-BeenThere:X-Mailman-Version:Precedence:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 Errors-To;
	bh=bxMItI+pnc+Qx9pUzWVIooOD4FdCdL85Yydk279dOqc=;
	b=VdnWd4ytLMmz65rsSXgO4ySdmU3FdTRAKEh2vtLbD8JbokvWlKqc9FGHQpvEJmG+vdgj
	 J3d5Cen4TetC9/lzWILAmgCgBHT9D5yGkVvaWtW6UsoPaFxnc+5buR8ibJQFhjKITfAIe
	 euzO2sBsHsWN4DuV2d9oXgxCsVA0cpZOA70HXWjERBlhTvGDGI/1iHRxX1pFyrOw1sjGL
	 QdGoxYZMHb8ROSgaEYJRL5z1/A5csXs8z0Yl/+htmTWeYb+JqGz/rFJ4WPUPRp42l9lqV
	 SxUeMs1PYjyx+Si9vRyqHGzAq0i3LcCHDby9269Lod7eHr9zLlu5a4mQyXHQAosEGiw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796085315;
	bh=bxMItI+pnc+Qx9pUzWVIooOD4FdCdL85Yydk279dOqc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=5K76JSVD+LtUjT/Bf4BDgPoFxhB2NkunUaa9Dy7XU+sxEF6pSNbVAFsC5+m+ePpeF
	 TgtfPG6vqWSCXmR6dP6tDvZBAM/9evmVVvSKjo12fc7Yw8j9+FboH/oMdLeS6YwzrR
	 laM7g0kVGTwwQZ2R15mSpOBbNS0j5McebKHEOyWCIvPWjNIxTMOTBKCQcK9Hb+76gB
	 0Skq5bTMTrhYCOYLXwpx45QSusR/ttD+cmW0zmWDHf7dNRBawON0PfvBdafiWZLiUs
	 5mYlh1d3duqZFQN+JEHlTlMLdPQbNUo4SOZ8FEfpc+N8zmc9shY94C2CdXnc9vtTF9
	 PHZOGpJfh6cmw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 880FE80F58;
	Tue,  1 Dec 2026 00:35:15 +0000 (UTC)
Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
 by lists1.osuosl.org (Postfix) with ESMTP id F2FA9373
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:13 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp3.osuosl.org (Postfix) with ESMTP id DBC12607D4
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:13 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id PRpjKdzq-M2q for <intel-wired-lan@lists.osuosl.org>;
 Tue,  1 Dec 2026 00:35:12 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 99E9A60730
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=195.10.208.40
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=195.10.208.40;
 helo=mout-b-210.mailbox.org; envelope-from=antonio@mandelbit.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp3.osuosl.org;
 dmarc=none (p=none dis=none) header.from=mandelbit.com
Authentication-Results: smtp3.osuosl.org; dkim=pass (2048-bit key,
 unprotected) header.d=mandelbit.com header.i=@mandelbit.com
 header.a=rsa-sha256 header.s=MBO0001 header.b=RvebpbA/
Received: from mout-b-210.mailbox.org (mout-b-210.mailbox.org [195.10.208.40])
 by smtp3.osuosl.org (Postfix) with ESMTPS id 99E9A60730
 for <intel-wired-lan@lists.osuosl.org>; Tue,  1 Dec 2026 00:35:10 +0000 (UTC)
Received: from smtp1.mailbox.org (smtp1.mailbox.org
 [IPv6:2001:67c:2050:b231:465::1])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest
 SHA256) (No client certificate requested)
 by mout-b-210.mailbox.org (Postfix) with ESMTPS id 4jdhk12jMDzFqXl;
 Tue, 01 Dec 2026 01:35:05 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=mandelbit.com;
 s=MBO0001; t=1796085305;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=bxMItI+pnc+Qx9pUzWVIooOD4FdCdL85Yydk279dOqc=;
 b=RvebpbA/Vs1AewWdK0NYTCqSr+219PqgEeciHaujqxShXeGsi5MS27DWUDUx97z0TAb3gY
 4GV3Yo8M2my2fIj/seLWDTzhzEzxIBKk96hdCRFXIMk/ufraE+qPSI3gxndOvoWBVuPGOB
 QIDZMPWDDLcB6IIyW3v2LCWFN7YZ6Z+BVgRvoY1FQNVqOzdosPPvXOowGZfbkq2eLXU6R4
 XKD/4zhUegHuG+jXNmvNYPXid0omWT+1pT0/nq1yhOHKS1/j4bBxSfsp2+JlM/phiXQx1d
 iz5/gigS+F9eWpD9fseWgj7pFlQ+xcnWLSttppIVwtNBl3M3qJrvYntinQaQgQ==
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
Subject: Re: [RFC PATCH net-next 0/9] amt: relay replication offload provider
 contract (RFC, not for merge, seeking a provider)
Date: Tue,  1 Dec 2026 01:34:47 +0100
Message-ID: <20261201003458.3731956-1-antonio@mandelbit.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261107184437.2783174-1-omar@blockcast.net>
References: <20261107184437.2783174-1-omar@blockcast.net>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
X-Rspamd-Queue-Id: 4jdhk12jMDzFqXl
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

Hi Omar,=0D
=0D
On Sat, Nov 07, 2026 at 06:44:28PM +0000, Omar Ramadan wrote:=0D
> This is an RFC and is NOT for merge. We are posting it to find a=0D
> provider: a Linux-attached device (DPU, SmartNIC, switch ASIC or P4=0D
> target) whose driver would implement the contract below. We will not=0D
> post a for-merge version until one in-tree driver with a named=0D
> maintainer implements it, [...]=0D
=0D
Per-patch comments are in the replies to each patch. Summary here.=0D
=0D
I built your amt-offload-rfc-v1 branch: W=3D1 is clean, and the amt KUnit=0D
suite passes 29/29 under KASAN and lockdep, with IPV6=3Dy and =3Dn.=0D
amt_offload.sh was not run, because it needs your unreleased iproute2 (?)=0D
patch.=0D
=0D
Series-level points:=0D
=0D
- The series does not apply to net-next, so it got no automated review:=0D
  Sashiko skipped it [1], and NIPA can't build or test it. Reviewers=0D
  have to rebuild your base by hand. Could you please post the prerequisite=
s=0D
  first, or rebase onto net-next?=0D
=0D
- The contract fixes a lot of policy in the core for an interface with=0D
  no users: per-packet generations, epochs, an op budget, ENOSPC=0D
  hysteresis, timeout/flush/replay, and an unimplemented ingress path.=0D
  Most of the bugs below live in that policy. I'd shrink it to=0D
  "member added/removed" notifications plus an offloaded state, and=0D
  leave retry and capacity decisions to the driver...if that makes=0D
  sense.=0D
=0D
- The performance section measures an unposted change on a 6.18=0D
  out-of-tree driver...Technically it tells us nothing about this series,=0D
  so it can probably go.=0D
=0D
> 1. This RFC registers providers in a registry keyed by the lower=0D
>    netdev and adds nothing to struct net_device or net_device_ops.=0D
>    Once a real driver exists, would you rather see a struct net_device=0D
>    field or an ndo instead?=0D
=0D
I think an ops pointer in struct net_device under IS_ENABLED(CONFIG_AMT),=0D
like macsec_ops, xfrmdev_ops and tlsdev_ops, would do.=0D
That removes the registry, the -EEXIST case, the registration lost on a=0D
netns move (see 1/9 and 2/9), and the provider's link dependency on amt.ko.=
=0D
=0D
> 2. Is netdevsim the right home for the reference provider, given it=0D
>    has no ingress classifier to simulate and so can only exercise the=0D
>    TX path?=0D
=0D
As a test vehicle next to a real driver, yes - it makes ense, and opt-in=0D
per device (see 7/9). On its own it only validates a contract shaped around=
 it.=0D
=0D
> 3. Is an in-kernel provider contract for a single tunnel driver=0D
>    acceptable at all, or would you want it expressed through an=0D
>    existing offload framework? We did not find one that models=0D
>    one-to-N unicast replication with per-destination encapsulation.=0D
=0D
TC flower with N tunnel_key + mirred actions is one-to-N replication=0D
with per-destination encap, and it is offloaded through flow_offload=0D
today.=0D
VXLAN head-end replication with MDB offload via switchdev is=0D
another "close" model.=0D
=0D
Please explain in the cover letter why neither fits.=0D
=0D
The possible gap I see is that AMT tunnels aren't netdevs and AMT isn't=0D
a known encap type, but that should be argued, not assumed?=0D
=0D
> 4. The per-relay offload state and counters are exposed in a sysfs=0D
>    offload/ group on the amt device for this RFC. We expect to move=0D
>    them to netlink (link xstats) for a for-merge version, and would=0D
>    like guidance on that.=0D
=0D
As per your statement, I agree you should go netlink only:=0D
- the mode as an attribute with a policy range;=0D
- bound state and path as read-only attributes in fill_info;=0D
- counters through IFLA_STATS_LINK_XSTATS;=0D
- hardware counters through IFLA_STATS_LINK_OFFLOAD_XSTATS;=0D
- provider health and capacity through the driver's own devlink.=0D
=0D
No sysfs group and no module parameters should be required at that=0D
point.=0D
=0D
Please also describe the attributes in=0D
Documentation/netlink/specs/rt-link.yaml: a linkinfo-amt-attrs set and=0D
an "amt" entry in linkinfo-data-msg, as ovpn and the other link kinds=0D
have. amt has no entry there today, while with one, YNL can create and=0D
inspect relays, and the selftest doesn't have to wait for iproute2=0D
(see 5/9 and 8/9).=0D
=0D
[1] https://sashiko.dev/#/patchset/20261107184437.2783174-1-omar%40blockcas=
t.net=0D
=0D
Best Regards,=0D
Antonio=0D
