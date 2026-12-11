Received: from smtp1.osuosl.org (smtp1.osuosl.org [140.211.166.138])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 690A0606A325
	for <intel-wired-lan@archiver.kernel.org>; Fri, 11 Dec 2026 11:32:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=osuosl.org header.i=@osuosl.org header.a=rsa-sha256 header.s=default header.b=5lT5szAZ;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=NHL0k/LQ
Received: from localhost (localhost [127.0.0.1])
	by smtp1.osuosl.org (Postfix) with ESMTP id 4B58B80D6A;
	Fri, 11 Dec 2026 11:32:54 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id TSV7eHJ7siUQ; Fri, 11 Dec 2026 11:32:53 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 42D5A80FFB
Authentication-Results: smtp1.osuosl.org; arc=none smtp.remote-ip=140.211.166.142
ARC-Seal: i=1; d=osuosl.org; s=arc; a=rsa-sha256; cv=none; t=1796988773;
	b=rkMZnbsZiMvYV11dh1TibIXEWiShN2nyRJTig4MY9iwDDUltOdCVIyo84MH8FSgYNdhM
	 5xWig+X9vYw3Xz3NYOco7LzPiB9SnOf8LmEl0HHuu3FJWSXtiHIlJgqOV4dhbwdwYICgR
	 00Lq7JtLJPjJDTzNHH7YoPZjPZA4qjCXL+y8VDI9x3/bj1eb8XxoeNEmEA2mHSlDUV/MM
	 hgcsdOVe4sB8UZ5ZYhYJg/jUQlZqtYXyd1Eb0Om0od4jZ+t3N8t12COkmoooV/GAXovZp
	 kU32ksAn1EF/mlDHIJMD/5O8Zs7xeRxrawywMRcPTRUir4pydqSq6udkDLu4qXThrJg==
ARC-Message-Signature: i=1; d=osuosl.org; s=arc; a=rsa-sha256;
	c=relaxed/relaxed; t=1796988773;
	h=X-Comment:DKIM-Signature:X-Original-To:Delivered-To:Received:
	 Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:X-Spam-Level:
	 X-Spam-Status:Received:ARC-Filter:Received-SPF:Received:
	 DKIM-Signature:X-MC-Rep:Received:X-MC-Unique:X-Mimecast-MFC-AGG-ID:
	 Received:Received:Message-ID:Date:MIME-Version:User-Agent:Subject:To:
	 Cc:References:From:Autocrypt:In-Reply-To:X-Scanned-By:
	 X-Mimecast-MFC-PROC-ID:X-Mimecast-Originator:Content-Language:
	 Content-Type:Content-Transfer-Encoding:X-BeenThere:X-Mailman-Version:
	 Precedence:List-Id:List-Unsubscribe:List-Archive:List-Post:List-Help:
	 List-Subscribe:Errors-To;
	bh=LDkRVY7PMzrRmvyQQmO3XygXDw5KDqy4mUBZXQbbNYI=;
	b=bcbSr8sFwTEj+UHShDb6zHCj6EAbPSsX2fcx9kNOtHFK5QtfVX7xFoye5Pbl5q5mwKSF
	 aKR0COOgPX9hhKbU4uE89+DYZbq+MNQT0EEvmbUC9HXwRGJx2eWCCTiP5iAwcIohT1v6E
	 H5S1XpvkVzifzuUAcNKrF4d0Rf1VhC++wa6yHwn3epClaXLcEB3oWV+6wmN6TUQLhf0qT
	 hMFNzOcZ4+gCZ85vjjqvedbZW1HVmEMXUz+Dicjvu88AwSpX6WAGV4Ge4YIlrsNsHx1jI
	 41T8bUzlFqrjQ/t6jIIPugEXvuWjRZYPc4h0W71x8vrt8KSY8OfR8zRe9LfXUnRMTjw==
ARC-Authentication-Results: i=1; smtp1.osuosl.org; 
	dmarc=pass header.from=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b="NHL0k/LQ";
	arc=none smtp.remote-ip=140.211.166.142
X-Comment: SPF check N/A for local connections - client-ip=140.211.166.142; helo=lists1.osuosl.org; envelope-from=intel-wired-lan-bounces@osuosl.org; receiver=<UNKNOWN> 
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=osuosl.org;
	s=default; t=1796988773;
	bh=LDkRVY7PMzrRmvyQQmO3XygXDw5KDqy4mUBZXQbbNYI=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To:List-Id:
	 List-Unsubscribe:List-Archive:List-Post:List-Help:List-Subscribe:
	 From;
	b=5lT5szAZIgZSKBsIrINGXq+Yg0jlIZNlFMCoc/SqjLmUiJRTqcPo8AVAVRywGtj55
	 EplPBrujwauZBfwGEt4uWFWueJ0G/OxKCfAezCaJc7Z4qCc8uRoYNmap1vsrnrSYcw
	 c/QUlsNo7kp7rheIeWX2KC5O9C31Klf1snpiF1KFFBrZVvAM13YgspjGkx0vxuOI5X
	 QMmsF60aI7j8qTpoSukMSbBGBjvWvjy7m3m3gyLH8k7EBWVw/N+KkmbqU+GU4YNDB7
	 Ml5U0ilqbxq/oPN+uusDtYQyMxHxwnyqYBiRRMozWTwB8pArOTFxxX3wbxHRE/7TwW
	 dXlzQCGc6VNYw==
Received: from lists1.osuosl.org (lists1.osuosl.org [140.211.166.142])
	by smtp1.osuosl.org (Postfix) with ESMTP id 42D5A80FFB;
	Fri, 11 Dec 2026 11:32:53 +0000 (UTC)
Received: from smtp1.osuosl.org (smtp1.osuosl.org [IPv6:2605:bc80:3010::138])
 by lists1.osuosl.org (Postfix) with ESMTP id 13DF82FF
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 11:32:52 +0000 (UTC)
Received: from localhost (localhost [127.0.0.1])
 by smtp1.osuosl.org (Postfix) with ESMTP id 05BE380FFB
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 11:32:52 +0000 (UTC)
X-Virus-Scanned: amavis at osuosl.org
Received: from smtp1.osuosl.org ([127.0.0.1])
 by localhost (smtp1.osuosl.org [127.0.0.1]) (amavis, port 10024) with ESMTP
 id rWBfrWGKESis for <intel-wired-lan@lists.osuosl.org>;
 Fri, 11 Dec 2026 11:32:51 +0000 (UTC)
ARC-Filter: OpenARC Filter v1.3.2 smtp1.osuosl.org 667FA80D6A
Authentication-Results: smtp1.osuosl.org;
 arc=none smtp.remote-ip=170.10.129.124
Received-SPF: Pass (mailfrom) identity=mailfrom; client-ip=170.10.129.124;
 helo=us-smtp-delivery-124.mimecast.com; envelope-from=ivecera@redhat.com;
 receiver=<UNKNOWN> 
Authentication-Results: smtp1.osuosl.org; dmarc=pass (p=quarantine dis=none)
 header.from=redhat.com
Authentication-Results: smtp1.osuosl.org;
 dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com
 header.a=rsa-sha256 header.s=mimecast20190719 header.b=NHL0k/LQ
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.129.124])
 by smtp1.osuosl.org (Postfix) with ESMTPS id 667FA80D6A
 for <intel-wired-lan@lists.osuosl.org>; Fri, 11 Dec 2026 11:32:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796988770;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references:autocrypt:autocrypt;
 bh=LDkRVY7PMzrRmvyQQmO3XygXDw5KDqy4mUBZXQbbNYI=;
 b=NHL0k/LQ5NfuUZwwdmrlQLSJn80ym18dcTwIZtlLktSKQQCgsYDk9t0I6fVVoptgVL9s7d
 KWd1VfCqU7N5xgGrF3YUtKcvMTmyE0SdGiS4diVeSPD730vX+2N4rZvTQRhpVb/S+vGAFM
 y9KbAB/5kAVSn61XjhlJfcPaSdCvq1M=
X-MC-Rep: binary re single
Received: from mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS with 8BITMIME (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-93-QDDRCn0YNwGsdZCPD-iz0Q-1; Fri,
 11 Dec 2026 11:32:40 +0000
X-MC-Unique: QDDRCn0YNwGsdZCPD-iz0Q-1
X-Mimecast-MFC-AGG-ID: QDDRCn0YNwGsdZCPD-iz0Q_1796988757
Received: from mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com
 (mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.4])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by mx-prod-mc-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS
 id 81EBB1956089; Fri, 11 Dec 2026 11:32:36 +0000 (UTC)
Received: from [100.91.101.41] (headnet03.pony-001.prod.rdu2.dc.redhat.com
 [10.4.224.30])
 by mx-prod-int-01.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTP
 id 6413630002C9; Fri, 11 Dec 2026 11:32:28 +0000 (UTC)
Message-ID: <c466170b-6e42-4d1f-a7a5-b3133ac1321d@redhat.com>
Date: Fri, 11 Dec 2026 12:32:27 +0100
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH RFC net-next 00/19] dpll: single-owner pins, board wiring
 as pin links
To: "Kubalewski, Arkadiusz" <arkadiusz.kubalewski@intel.com>,
 "netdev@vger.kernel.org" <netdev@vger.kernel.org>
Cc: Vadim Fedorenko <vadim.fedorenko@linux.dev>, Jiri Pirko
 <jiri@resnulli.us>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap
 <rdunlap@infradead.org>, "David S. Miller" <davem@davemloft.net>,
 Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
 Paolo Abeni <pabeni@redhat.com>, Simon Horman <horms@kernel.org>,
 Donald Hunter <donald.hunter@gmail.com>,
 "Nguyen, Anthony L" <anthony.l.nguyen@intel.com>,
 "Kitszel, Przemyslaw" <przemyslaw.kitszel@intel.com>,
 Andrew Lunn <andrew+netdev@lunn.ch>,
 "Lobakin, Aleksander" <aleksander.lobakin@intel.com>,
 Richard Cochran <richardcochran@gmail.com>,
 "linux-doc@vger.kernel.org" <linux-doc@vger.kernel.org>,
 "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
 "intel-wired-lan@lists.osuosl.org" <intel-wired-lan@lists.osuosl.org>,
 Min Li <min.li@microchip.com>, "Nitka, Grzegorz" <grzegorz.nitka@intel.com>,
 Karol Kolacinski <karol.kolacinski@intel.com>,
 Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
 "Oros, Petr" <poros@redhat.com>
References: <20261126203231.934632-1-ivecera@redhat.com>
 <MW4PR11MB6984F03386BB443ABE4CD5309B4A2@MW4PR11MB6984.namprd11.prod.outlook.com>
 <7f61b962-b2ac-4aee-b009-559c4c47deec@redhat.com>
 <SA1PR11MB69680E0717A4E49279E3BCFA9B542@SA1PR11MB6968.namprd11.prod.outlook.com>
From: Ivan Vecera <ivecera@redhat.com>
Autocrypt: addr=ivecera@redhat.com; keydata=
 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
In-Reply-To: <SA1PR11MB69680E0717A4E49279E3BCFA9B542@SA1PR11MB6968.namprd11.prod.outlook.com>
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.4
X-Mimecast-MFC-PROC-ID: zsa8L974dCjiGSfsQWr_GiO3xPRePfY1K7eys3LFBxY_1796988757
X-Mimecast-Originator: redhat.com
Content-Language: en-US
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,
	HEADER_FROM_DIFFERENT_DOMAINS,MAILING_LIST_MULTI,SPF_HELO_PASS,
	USER_AGENT_SANE_1 autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On 12/10/26 19:11, Kubalewski, Arkadiusz wrote:
> Getting lost. The per PF txc dpll device is already there, it got
> registered output pin from zl driver (shared with fwnode), new
> approach needs to create additional synce pin within ice driver and
> only link to the zl chip pin, correct?

Correct. The TXC DPLL stays as it is, only its input changes: instead
of the zl3073x output pin it is EXT_SYNCE, a pin of ice, and ice links
it with the zl3073x output (OUT3 on the GNR-D). TIME_REF on the TSPLL
works the same way.

> And still need to wait for peer to appear before the link is created,
> that complexity still in the driver. Need to perform async link
> creation and do not stop init for such cases.

No, nothing waits. The link names the other end by its firmware node,
not by its dpll_pin. ice reads the node from its own "dpll-pins"
property, as it does today, and the node is there from boot, whether
zl3073x is loaded or not. Today ice then looks up the zl3073x pin by
the node and waits on the notifier chain when the pin is not there
yet. After the series it only adds the link to its own pin, before it
registers the pin:

   fwnode = fwnode_find_reference(dev_fwnode(dev), "dpll-pins", index);
   dpll_pin_link_add(pin, fwnode);
   dpll_pin_register(txc_dpll, pin, &txclk_ops, priv);

and the init goes on. Whenever the zl3073x pin with that node gets
registered, before or after ice, the core reports the link at both
ends and notifies the pin that was there first. When zl3073x goes
away, the link is no longer reported and the ice pin stays. So the
notifier work, fwnode_dpll_pin_find() and the zl3073x pin references
are gone from ice, and the probe order does not matter.

> The other case where rclk pin is muxed to the zl input - as pointed
> only registered pin is shown to the user, but as we want to introduce
> the linked-pins, maybe this should be allowed? Such linked pin would
> be visible - as long as the other is registered with a device ->
> maybe increased complexity on dpll subsystem part but drivers/users
> wouldn’t have to deal with extra dpll devices and their handling,
> where being provided single deterministic approach on all such cases
> further.

I looked at that, but a pin needs more than being visible. 16 of the
20 pin callbacks take a DPLL and its priv, and the state of a pin is
always a state on a parent, a DPLL or a parent pin. A port pin that
hangs only on a link has neither, so the core would need a second kind
of pin without a DPLL: other callbacks, a state kept on the link, and
rules which driver to call for it. That is the kind of complexity the
series takes out of the core, and the link would stop being only a
wire.

There is also the lifetime. The routing lives in the NIC, but the port
pins would come and go with the zl3073x pins, for example on every
zl3073x devlink reload, which unregisters its DPLLs. User space would
see all port pins deleted and created again, and could not read or set
the routing meanwhile. With the mux device the ice objects depend only
on ice, and only the linked pins get a notification.

For a driver the device is nothing new: a DPLL device with input and
output pins is how a driver shows its own clock selection today, so
ice uses the API as it is. For a user the path from the netdev stays:
the port pin and its parents, only the parent is now the mux device
instead of the zl3073x input.

> [...]
>> That would give the link a meaning beyond the wire (I4) and tie the
>> ice objects to zl3073x again: the mux pin and the routing of all ports
>> would come and go with the zl3073x pin. With the device, the ice pins
>> exist on their own, also without zl3073x loaded, and a request about
>> them runs only ice callbacks.
>>
> 
> Good point, but I am not sure if that matters, for the end-user both
> are needed. The ice pins on their own are useless without the zl status.
>

Agreed that a user needs both ends, and the user gets both: the port
pin, its mux, RCLK0 and the zl3073x input linked with it. The point is
only that each end depends on its own driver, as above. The routing is
not useless alone either: it can be read and set before zl3073x is
loaded or while it reloads, and the NIC drives the recovered clock out
whether zl3073x reports it or not.

>> device-id-get cannot tell apart DPLLs that differ only in the index
>> the driver gives them. That is already so for a zl3073x with more
>> channels of one type, for example all channels are PPS when the
>> firmware has no dpll-types. User space can find a mux through its
>> pins: from the netdev, its port pin lists both muxes as parents, and
>>from the zl3073x side, the input is linked with RCLK0 or RCLK1, whose
>> parent is the mux. For a direct lookup, device-id-get would need
>> another key, such as the device index or a label. Do you see a user
>> that needs it, or is the lookup through the pins enough?
>>
> 
> I don't think it is right to do so, even now for zl, how do they differ?
> 
> You mean 'mux' as a dpll device with this new approach, right now there
> is no such issue on ice driver.
> 
> This seems a bit magic, to determine dpll device from rclk pins and
> their connections, isn’t it?

Fair enough. The zl3073x channels of one type differ only in the index
the driver passes to dpll_device_get(), and netlink does not report
it. And yes, I meant the mux devices. The series brings the same gap
to ice, where TXC avoids it with a clock-id per PF. The muxes cannot
simply get different clock-ids: a port pin is registered with both, so
both must be of its owner.

So I would rather close the gap in the core, for all drivers. Two
options for discussion:

1. Device index: report the index the driver passes to
    dpll_device_get() as a new attribute, and accept it as a key in
    device-id-get. It is simple and needs no driver change, but the
    number means something else in each driver.

2. Device label: an optional label set by the driver, like the board
    label of a pin, reported by device-get and accepted as a key by
    device-id-get. ice would name the muxes after their outputs (RCLK0,
    RCLK1), zl3073x could read the names from a new property next to
    dpll-types. It needs a small addition to the driver API, but the
    name tells the user what the device is.

Either would be a separate series, as it is not tied to the links.
Any preference, or other ideas?

> [...]
>>
>> Each end of a link stays a normal pin of its driver, so frequency ops
>> can be added to it at any time. ice sets the divider of the recovered
>> clock by the link speed, so if the frequency is to be reported, ice
>> can do it on RCLK0 and RCLK1, its own pins, and user space reads both
>> ends of the link. What the series rules out is one driver reading or
>> setting the frequency of a pin of another driver through the link.
>> Nothing passes the frequency between the two drivers today either:
>> the recovered clock pin of ice has no frequency ops, and zl3073x does
>> not listen to the notifier chain.
>> The link is a nest, so a link attribute can be added later if one is
>> needed - or a link attribute with path delay (in ps) between two pins
>> could be useful for userspace to compute proper delay compensation.
>>
> 
> Sure, that makes sense. My frequency question is exactly related to
> the mentioned dividers. As pointed right now ice does keep RCLK output
> frequency constant, so there is no need on updating input DPLL
> frequency, but there are possible cases where such constant RCLK
> output won't be possible for some HW designs (i.e. E825 and lower link
> speeds) and in such case it would make sense to allow frequency
> reconfiguration also through the pin links.
> I am not saying we need it today, just to keep in mind this further
> extensibility.

That case is already here. On the GNR-D the RCLK pins give 78.125 MHz
with a port at 25 Gb/s, but 62.5 MHz with a port at 1 Gb/s (125 MHz
divided by 2 in ice_tspll_get_div_e825c()), and in my tests the
zl3073x input had to be set to 62.5 MHz by hand. Neither the current
code nor the series does anything about it. With the links, ice would
report the frequency on RCLK0 and RCLK1 and send a change notification
when the link speed changes it. The notification of RCLK0 carries its
linked pin, so user space knows which zl3073x input to set to the new
frequency. I would leave that to user space rather than let the
drivers talk to each other over the link, which would make the whole
subsystem more complex again.

> And agree that such path delay seems pretty useful to be there.

Good, I'll keep it in mind.

>>>> 6. Should the locking series be rebased on top of this?
>>>>
>>>
>>> Those needs to be serialized?
>>
>> Yes, this series first. With single-owner pins a request runs the
>> callbacks of one driver only, so the locking series shrinks to the
>> model from the other thread: dpll_lock protects only the objects and
>> each driver serializes its own callbacks, as PTP drivers do. Without
>> this series it needs one of the options A-E.
>>
> 
> I would vote for the rebase on top of this, fixing locking issue
> could possibly go to net, but TBH, this also seems kind of refactor.

Agreed. The stall is real, but fixing it changes the locking model,
so it is net-next material. I'll rebase the locking series on top of
this one.

Thanks,
Ivan

PS: The two cases from the GNR-D as pictures. Arrows show the signal,
[..] is a DPLL device, the rest are pins, === is a link, and the
vertical line separates the objects of ice and zl3073x.

1. Recovered clock (RCLK0 and RCLK1)

Before:

                ice                    |    zl3073x
                                       |
    eno1np0 --+                        |
    eno1np1 --+--------------------------> REF1P --+--> [EEC]
    ...       |                        |           |
    eno2np3 --+--------------------------> REF1N --+--> [PPS]

    The port pins are child pins of REF1P and REF1N, so they are
    registered with the zl3073x DPLLs, and a port is routed by its
    state on REF1P or REF1N.

After:

                ice                    |    zl3073x
                                       |
    eno1np0 --+--> [mux 0] --> RCLK0 ===== REF1P --+--> [EEC]
    eno1np1 --+                        |           |
    ...       |                        |           |
    eno2np3 --+--> [mux 1] --> RCLK1 ===== REF1N --+--> [PPS]

    The port pins are inputs of both muxes, and a port is routed by its
    state on mux 0 or mux 1. Only the links cross the line.

2. TX reference (TXC) and time reference (TSPLL)

Before:

             zl3073x             |              ice
                                 |
    [EEC] --+--> OUT3 --+-------------------------> [TXC PF0]
            |           +-------------------------> [TXC PF1]
            |           +-------------------------> ... (8 PFs)
            |                    |
            +--> OUT4 ----------------------------> [TSPLL]

    OUT3 and OUT4 are registered with the DPLLs of ice.

After:

             zl3073x             |              ice
                                 |
    [EEC] --+--> OUT3 ==+============ EXT_SYNCE --> [TXC PF0]
            |           +============ EXT_SYNCE --> [TXC PF1]
            |           +============ ... (8 PFs)
            |                    |
            +--> OUT4 =============== TIME_REF ---> [TSPLL]

    EXT_SYNCE and TIME_REF are pins of ice. EXT_EREF0, the other input
    of TXC, is the same in both and not shown.

