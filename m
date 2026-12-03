Received: from smtp3.osuosl.org (smtp3.osuosl.org [140.211.166.136])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 513DB606A32C
	for <intel-wired-lan@archiver.kernel.org>; Thu,  3 Dec 2026 13:32:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=3oOJjxJs;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FMKTGt0B
Received: from localhost (localhost [127.0.0.1])
	by smtp3.osuosl.org (Postfix) with ESMTP id 2E07761778;
	Thu,  3 Dec 2026 13:32:04 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp3.osuosl.org ([127.0.0.1])
 by localhost (smtp3.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id plLCJXKDhCJ9; Thu,  3 Dec 2026 13:32:02 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp3.osuosl.org 4F209616BB
Authentication-Results: smtp3.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796304722;
	b=Klv56o5AHQbQt9wYeksVBqEA7yZiVYCo0BHtWK6wI5QT1fa4p+5lXSNznrqC6k7teCut
	 7+803mQxayNF+GT2HMWqP1lQpHibWzomjCPhAU2y9nXvwUKgDA2mHc/Kxt7gvzFJ1LGtr
	 D52mCc1f7CMbaZGakoBFk1vD10yMAjWJGhq7bI+5SwEQG7jpvgY3LSEcEeGFZgKUOgMU4
	 z8Vkwpa0Ue1vco8aQBVkMa3tiZj8iCFrjKy9UkGUcf8x8eDI0ijYQEreLzWTl8xkkSRKX
	 QVG8VSPfTAP4rX+FAb3nK7Usfa4ppD+pqshRQ8HSV7orQD34v0JEi5T95c1l5asApRQ==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796304722;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:Received:
	 Received:DKIM-Signature:Subject:From:To:Cc:Date:Message-ID:
	 In-Reply-To:References:X-sashiko-severity:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=+ma0Q05okcC3OgktQEbhrre5hJOqd5L1WhUFydBw84A=;
	b=caK5Oadx7nXaGG/j0u7dniHppA5nQ8ZKRP39uMAdOqF0omkP6Gf6W1fGd1hsRoHvtgGn
	 K6hgVWxjr9RAMTrDJ0rEP2M5MQARJGXfjMQpUcLrBw/+E3vNpCCTh75AIKie0i8fAuTla
	 4dFOsPz73sQSpkyuf1xokMciDzsvah2h+M9diJ+EsxvLkcsEnSBFuEMgVQKdLs4Upb10S
	 IwaxOAKU20Tvfgf4N7AVUBen2B++Ci3eod8bMdg17xEK/rv9y1lN1M/oHy0hTLwvE4mfg
	 ljrFKe4DIMQ0ctEpFnMhW9H1Vrus8+AIngszPiqIh9j6AOpd48+uxYhjh9qaQwfZKbA==
ARC-Authentication-Results: i=1; smtp3.osuosl.org; 
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796304722;
	bh=+ma0Q05okcC3OgktQEbhrre5hJOqd5L1WhUFydBw84A=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=3oOJjxJslWvFHcfu4lj2dTp23WbPmigwUyWSez6eket+JvDu1EdOT9RlMK/qrmTZ/
	 zQcZJ/bZdrSjFa8JiHBwiylDdV/KwIPwTLuGdR45QYbGekE7oV4+SyGDzayjA3aIqF
	 Vwvk5znU3YaDtwoRtteBQanV/cyaayNdeiP7LeZDTcVyiYcIK2WTi/k0uWx+vCKbRa
	 b4nnsTH75aI1nSv/1SitOutmJgP2WuSLaEys/jYj49McO/mN9SjW5FmMW4qDbcD4ur
	 pl83EuxAL7b6HS6hAYzbNv4JeVB+21nkq9gPZGx1TMQmqWin1iPJ2G+cmuQXjLycG0
	 MLdb1OELb5qJw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp3.osuosl.org (Postfix) with ESMTP id 4F209616BB;
	Thu,  3 Dec 2026 13:32:02 +0000 (UTC)
Received: from smtp2.osuosl.org (smtp2.osuosl.org [140.211.166.133])
 by lists1.osuosl.org (Postfix) with ESMTP id 87DE43DB
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 13:32:00 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp2.osuosl.org (Postfix) with ESMTP id 7A0D340A2C
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 13:32:00 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp2.osuosl.org ([127.0.0.1])
 by localhost (smtp2.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id grsaw-m77CIc for <intel-wired-lan@lists.osuosl.org>;
 Thu,  3 Dec 2026 13:31:59 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp2.osuosl.org 3786940A38
Authentication-Results: smtp2.osuosl.org; arc=none
 smtp.remote-ip="2600:3c0a:e001:78e:0:1991:8:25"
Received-SPF: Pass (mailfrom) identity=mailfrom;
 client-ip=2600:3c0a:e001:78e:0:1991:8:25; helo=sea.source.kernel.org;
 envelope-from=netdev-bot+sashiko@kernel.org; receiver=<UNKNOWN> 
Authentication-Results: smtp2.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=kernel.org
Authentication-Results: smtp2.osuosl.org;
 dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org
 header.a=rsa-sha256 header.s=k20260515 header.b=FMKTGt0B
Received: from sea.source.kernel.org (sea.source.kernel.org
 [IPv6:2600:3c0a:e001:78e:0:1991:8:25])
 by smtp2.osuosl.org (Postfix) with ESMTPS id 3786940A38
 for <intel-wired-lan@lists.osuosl.org>; Thu,  3 Dec 2026 13:31:58 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 61B3844E3E;
 Thu,  3 Dec 2026 13:31:58 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 938901F00893;
 Thu,  3 Dec 2026 13:31:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796304718;
 bh=+ma0Q05okcC3OgktQEbhrre5hJOqd5L1WhUFydBw84A=;
 h=Subject:From:To:Cc:Date:In-Reply-To:References;
 b=FMKTGt0BdZxeEZVTF577hHdVA/gnjpuCKRxu6lOMFbVarMYpN4c2d1X5IEmiOmd16
 7zGm1CnS+msyRRHaF2xIczJ+6xwERmzkBsEWrAQSZ2RYpBKJzUAKQlk0rvq2Iyo9+S
 GPy3An2lsibW9cE4WWmWHTU6j/C7tBeOSYQQdhRBFQbD84ZyuMKCYz0LeuQjcyEIWc
 cdd4kL95kWXeqPhLcFtdeGxvhZFlZ3w+smo4rYUJJTtXhiS3iTjpigzbiwLA+6UGgk
 4A23wdXjDRTj01RKnxEjcBpz2JJ46VxTtVxHIWLmbar1rXcsqF2KasSaaX2xZlQFTU
 aLADoPQXDtKiw==
Subject: Re: [PATCH net 3/3] devlink: make room for many nested instances in a
 dev message
From: netdev-bot+sashiko@kernel.org
To: przemyslaw.kitszel@intel.com
Cc: netdev@vger.kernel.org, pabeni@redhat.com, willemb@google.com,
 donald.hunter@gmail.com, jiri@resnulli.us, intel-wired-lan@lists.osuosl.org,
 anthony.l.nguyen@intel.com, davem@davemloft.net, edumazet@kernel.org,
 kuba@kernel.org, horms@kernel.org, andrew+netdev@lunn.ch, poros@redhat.com
Date: Thu, 03 Dec 2026 13:31:57 +0000
Message-ID: <179630471718.3146.7791163240760595954@kernel.org>
In-Reply-To: <20261202124956.18277-4-przemyslaw.kitszel@intel.com>
References: <20261202124956.18277-4-przemyslaw.kitszel@intel.com>
X-sashiko-severity: Medium
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-10.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue(s) to consider.

Critical: 0 · High: 0 · Medium: 1 · Low: 0

If you believe none of the issues are legitimate, please reply to each
issue of Medium severity or higher and explain why the AI is wrong.
If any of them are legitimate and you plan to respin, please let patchwork
know by including "pw-bot: cr" as a separate line at the end of your reply
(one such reply per series is enough).

- [Medium] In `devlink_nl_get_pre_dumpit()` (net/devlink/dev.c),
  `cb->min_dump_alloc` is set to the largest size estimate of any…

--

devlink: make room for many nested instances in a dev message

This commit sizes the DEVLINK_CMD_GET doit reply and the NEW/DEL
notification so they include the handles of all nested devlink instances.
For the dump, it adds a start callback that sets min_dump_alloc to the
largest estimated message size among the instances. It also makes devlink
dumps fail with -EMSGSIZE when an instance does not fit in an empty skb.

Closes: https://lore.kernel.org/netdev/20261126094321.40071-1-poros@redhat.com

> diff --git a/net/devlink/dev.c b/net/devlink/dev.c
> index b7e5aebf13be5..07fad82d9e1c1 100644
> --- a/net/devlink/dev.c
> +++ b/net/devlink/dev.c
> @@ -156,6 +156,21 @@ static int devlink_nl_nested_fill(struct sk_buff *msg, struct devlink *devlink)
>  	return 0;
>  }
>  
> +static size_t devlink_nl_dev_msg_size(struct devlink *devlink, size_t size)
> +{
> +	unsigned long rel_index;
> +	void *unused;
> +
> +	xa_for_each(&devlink->nested_rels, rel_index, unused)
> +		size += devlink_rel_devlink_handle_size(rel_index);
> +	return size;
> +}
> +
> +static size_t devlink_nl_dev_dump_size(struct devlink *devlink)
> +{
> +	return devlink_nl_dev_msg_size(devlink, 512);
> +}
> +

[ ... ]

> @@ -240,13 +257,34 @@ int devlink_nl_get_doit(struct sk_buff *skb, struct genl_info *info)
>  	return genlmsg_reply(msg, info);
>  }
>  
> +int devlink_nl_get_pre_dumpit(struct netlink_callback *cb)
> +{
> +	struct net *net = sock_net(cb->skb->sk);
> +	struct devlink *devlink;
> +	unsigned long index;
> +
> +	/* no instance lock, the size is only a hint for the first dump skb */
> +	devlinks_xa_for_each_registered_get(net, index, devlink) {
> +		cb->min_dump_alloc = max(cb->min_dump_alloc,
> +					 devlink_nl_dev_dump_size(devlink));
> +		devlink_put(devlink);
> +	}
> +	return 0;
> +}

[Severity: Medium]
Can this make "devlink dev show" fail for readers with a page-sized
buffer, in setups where it worked before this patch?

min_dump_alloc ends up as the largest estimate over all instances in the
netns. netlink_dump() then uses it for every skb of the dump, not only the
first one:

net/netlink/af_netlink.c:netlink_dump() {
    ...
	alloc_min_size = max_t(int, cb->min_dump_alloc, NLMSG_GOODSIZE);

	max_recvmsg_len = READ_ONCE(nlk->max_recvmsg_len);
	if (alloc_min_size < max_recvmsg_len) {
		alloc_size = max_recvmsg_len;
    ...
	if (!skb) {
		alloc_size = alloc_min_size;
    ...
	skb_reserve(skb, skb_tailroom(skb) - alloc_size);
    ...
}

So once one instance's estimate goes over 4096, every dump skb is sized
above a page. Each skb is packed with as many messages as fit, including
skbs that only carry small instances with no nested devlinks.

The estimate is also noticeably higher than what actually gets put. The
512 byte base in devlink_nl_dev_dump_size() is about 240 bytes more than
the rest of the message (~270 bytes).

devlink_nl_nested_handle_size() always counts a u64 DEVLINK_ATTR_INDEX and
DEVLINK_ATTR_NETNS_ID. The put side looks like this:

net/devlink/devl_internal.h:devlink_nl_put_handle() {
    ...
	if (nla_put_uint(msg, DEVLINK_ATTR_INDEX, devlink->index))
		return -EMSGSIZE;
    ...
}

devlink->index is a u32, so it gets a 4 byte payload.
devlink_nl_put_nested_handle() only adds the netns id when the netns
differs. That is about 12 bytes of slack per same-netns handle.

As a rough example, take an ice PF with about 70 SF devlinks ("auxiliary"
and "ice.sf.N", about 44 bytes per handle). Its real message is about
272 + 44 * 70 = 3350 bytes, which even fit the old NLMSG_DEFAULT_SIZE
buffer. Its estimate is about 512 + 56 * 70 = 4430 bytes.

The SF instances are in the same netns, at about 250 bytes per message. So
about 17 of them get packed into one 4430 byte skb, and iproute2 gets
ENOSPC on the first recv. Before the patch, alloc_size was max_recvmsg_len
(4096) and every message fit.

Would it make sense to raise min_dump_alloc only for the skb that needs
it? Or could the estimate be tightened so it does not cross a page when
the real message does not?

For the larger counts this patch targets (more than ~80 SFs, and later
256 VFs), the devlink_nl_get_doit() reply is now delivered, but it is
larger than a page. So iproute2 gets ENOSPC instead of EMSGSIZE.

The dump also now fails outright. Before, it listed the instances that
come before the large one.

Given the Closes: tag, should the commit message say that iproute2 still
can't show these setups?

-- 
Sashiko AI review · https://netdev-ai.bots.linux.dev/sashiko/#/patchset/20261202124956.18277-1-przemyslaw.kitszel%40intel.com
